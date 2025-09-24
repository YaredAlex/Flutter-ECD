import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/shg_management/shg_administration/controller/edit_shg.dart';

class AddSHGController extends BaseFormController {
  SHGEdit? shgEdit;
  AddSHGController({this.shgEdit}) {
    baseEdit = shgEdit;
    init();
  }

  @override
  String get docType => "Self Help Group";

  @override
  String get storageKey => "Self Help Group Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    if (baseEdit == null) {
      await submitFormWithFile(fieldValues);
    } else {
      await updateFormWithFile(baseEdit!.getId, fieldValues);
    }
    await PopupService.showSuccess(
      title: "Success",
      message: "SHG ${baseEdit == null ? "created" : "edited"} successfully",
    );
    return "success";
  }

  @override
  void populateTabs(int index, dynamic fieldValues) {
    //No task
    return;
  }
}
