import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/abstact_base/base_model.dart';
import 'package:ecd/common/form/view/photo_form.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;

class CreateCenterController extends BaseFormController {
  BaseModel? model;
  CreateCenterController({this.model}) {
    initialValue = model;
    init();
  }

  @override
  String get docType => "ECD Center";

  @override
  String get storageKey => "ECD Center Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    await submitFormWithFile(fieldValues);
    PopupService.showSuccess(
      title: "Success",
      message: "ECD Center created successfully",
    );
    return "success";
  }

  fetchPhotoForm(RxMap<String, dynamic> fieldValues, int index) async {
    List<dynamic> photoTab = [];
    // tabs[index] is List<Field> and we need to get the fieldname of the first Field
    String fieldName =
        tabs[index].isNotEmpty ? (tabs[index][0] as Field).fieldname : "photos";
    photoTab = [
      PhotoForm(
        fname: fieldName,
        initialImages: [],
      )
    ];

    if (photoTab.isNotEmpty) {
      setTabsVal(index: index, val: photoTab);
    }
  }

  @override
  void populateTabs(int index, RxMap<String, dynamic> fieldValues) {
    if (index == 1) fetchPhotoForm(fieldValues, index);
    return;
  }
}
