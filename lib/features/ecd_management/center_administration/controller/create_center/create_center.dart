import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/form/view/photo_form.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/ecd_management/center_administration/controller/center_edit.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;

class CreateCenterController extends BaseFormController {
  CenterEdit? centerEdit;
  CreateCenterController({this.centerEdit}) {
    baseEdit = centerEdit;
    init();
  }

  @override
  String get docType => "ECD Center";

  @override
  String get storageKey => "ECD Center Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    if (baseEdit == null) {
      await submitFormWithFile(fieldValues);
    } else {
      await updateFormWithFile(baseEdit!.getId, fieldValues);
    }
    await PopupService.showSuccess(
      title: "Success",
      message: "Center ${baseEdit == null ? "created" : "edited"} successfully",
    );
    return "success";
  }

  fetchPhotoForm(dynamic fieldValues, int index) async {
    List<FormValueView> photoTab = [];
    // tabs[index] is List<Field> and we need to get the fieldname of the first Field
    if (fieldValues is RxMap<String, dynamic>) {
      String fieldName = tabs[index].isNotEmpty
          ? (tabs[index][0] as Field).fieldname
          : "photos";
      photoTab = [
        PhotoForm(
          fname: fieldName,
          initialImages: [],
        )
      ];
    }

    if (photoTab.isNotEmpty) {
      setTabsVal(index: index, val: photoTab);
    }
  }

  @override
  void populateTabs(int index, dynamic fieldValues) {
    if (index == 1) fetchPhotoForm(fieldValues, index);
    return;
  }
}
