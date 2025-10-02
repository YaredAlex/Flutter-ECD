import 'dart:io';
import 'package:ecd/common/abstact_base/any_form_controller.dart';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/abstact_base/base_edit.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/form/view/photo_form.dart';
import 'package:ecd/utils/mixins/document_loader_mixin.dart';
import 'package:ecd/utils/mixins/field_storage_mixin.dart';
import 'package:ecd/utils/mixins/serializer/field_serializer_mixin.dart';
import 'package:ecd/utils/mixins/tab_creation_mixin.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:dio/dio.dart';

abstract class BaseFormController extends AnyFormController
    with
        FieldStorageMixin,
        TabCreationMixin,
        DocumentLoaderMixin,
        FieldSerializerMixin {
  List<List<dynamic>> tabs = [];
  List<String> stepTitles = [];
  BaseEdit? baseEdit;
  void populateTabs(int index, dynamic fieldValues);

  Future<void> init() async {
    // removeFormStorage();
    isLoading.value = true;
    try {
      if (await hasData()) {
        await initializeForm();
      } else {
        await fetchForm();
        await initializeForm();
      }
    } catch (e) {
      debugPrint("$e");
      showApiError(e);
    } finally {
      isLoading.value = false;
      isReady.value = true;
    }
  }

  void setTabsVal({required int index, required List<dynamic> val}) {
    // debugPrint("before $tabs");
    List<List<dynamic>> newTabs = [];
    for (int i = 0; i < tabs.length; i++) {
      if (i == index) {
        newTabs.add(val);
      } else {
        newTabs.add(tabs[i]);
      }
    }
    tabs = newTabs;
  }

  Future<void> fetchForm() async {
    List<Map<String, dynamic>> jsonData = await fetchDocMetaData();
    List<Field> fields = await fromJsonToListWithOptionsFetch(jsonData);
    await saveForm(fields);
  }

  /// Load a stored form and create tabs + step titles.
  Future<void> initializeForm() async {
    List<Field> fields = await loadFormStorage();
    TabsWithStepTitle tabsWithStepTitle = getTabsWithStepTitle(fields);
    tabs = tabsWithStepTitle.tabs;
    stepTitles = tabsWithStepTitle.stepTitles;
    //if tabs need to be edited
    editTabs(tabs);
  }

  void editTabs(List<List<dynamic>> tabs) {
    //do nothing here override it in child class
  }
  @override
  List<dynamic> getField(int index) => tabs[index];

  @override
  List<String> getStepTitles() => stepTitles;
  @override
  Future<void> formRefresh(RxInt current) async {
    final res = await showConfirmationDialog();
    if (!res) return;
    isLoading.value = true;
    try {
      //fetchForm also saves form
      await fetchForm();
      // debugPrint("form fetched");
      initializeForm();
      current.value = 0;
    } catch (e) {
      isLoading.value = false;
      showApiError(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<String> submitFormWithFile(Map<String, dynamic> fieldValues) async {
    final values = fieldValues
        .map((key, value) => MapEntry(key, value is Rx ? value.value : value));
    Map<String, dynamic> textData = {};
    List<Map<String, dynamic>> fileData = [];
    for (String key in values.keys) {
      if (values[key] is FormValueView) {
        values[key] = (values[key] as FormValueView).getValue();
        if (values[key] is PhotoForm) {
          fileData = values[key];
        } else {
          textData[key] = values[key];
        }
      } else {
        textData[key] = values[key];
      }
    }

    //make two api calls one for data and one for photos
    //1. api call for saving data
    final res = await ApiService().post("/resource/$docType", data: textData);
    //upload photos
    if (fileData.isNotEmpty) {
      //add doctype and docname to fileData
      for (var document in fileData) {
        document["doctype"] = docType;
        document["docname"] = res["data"]["name"];
      }
      var files = [];
      for (var document in fileData) {
        var response;
        if (document["type"] == "file" && document["file"] is File) {
          File file = document["file"];
          FormData formData = FormData.fromMap({
            "fieldname": document["fieldname"],
            "doctype": document["doctype"],
            "docname": document["docname"],
            "is_private": 0,
            "file": await MultipartFile.fromFile(
              file.path,
              filename: file.path.split("/").last,
            ),
          });
          //2. api call for saving image
          response =
              await ApiService().post("/method/upload_file", data: formData);
          debugPrint("Response is $response ");
          //need to update doctype with attached image
        } else if (document["type"] == "url" && document["file"] is String) {
          response = await ApiService().post("/method/upload_file", data: {
            "fieldname": document["fieldname"],
            "doctype": document["doctype"],
            "docname": document["docname"],
            "file_url": document["file"],
          });
        }
        files.add(response['message']['file_url']);
      }
    }

    return "success";
  }

  Future<String> updateFormWithFile(
    String docName,
    Map<String, dynamic> fieldValues,
  ) async {
    final values = fieldValues.map(
      (key, value) => MapEntry(key, value is Rx ? value.value : value),
    );

    Map<String, dynamic> textData = {};
    List<Map<String, dynamic>> fileData = [];

    for (String key in values.keys) {
      if (values[key] is FormValueView) {
        values[key] = (values[key] as FormValueView).getValue();
        fileData = values[key];
      } else {
        textData[key] = values[key];
      }
    }

    // update the main doc
    final res = await ApiService().put(
      "/resource/$docType/$docName",
      data: textData,
    );

    // upload files if any
    if (fileData.isNotEmpty) {
      for (var document in fileData) {
        document["doctype"] = docType;
        document["docname"] = res["data"]["name"];
      }

      for (var document in fileData) {
        if (document["type"] == "file" && document["file"] is File) {
          File file = document["file"];
          FormData formData = FormData.fromMap({
            "fieldname": document["fieldname"],
            "doctype": document["doctype"],
            "docname": document["docname"],
            "is_private": 0,
            "file": await MultipartFile.fromFile(
              file.path,
              filename: file.path.split("/").last,
            ),
          });

          await ApiService().post("/method/upload_file", data: formData);
        } else if (document["type"] == "url" && document["file"] is String) {
          await ApiService().post("/method/upload_file", data: {
            "fieldname": document["fieldname"],
            "doctype": document["doctype"],
            "docname": document["docname"],
            "file_url": document["file"],
          });
        }
      }
    }

    return "success";
  }
}
