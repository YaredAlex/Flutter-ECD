import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/shg_management/member/controller/edit_shg_member_ctrl.dart';

class AddSHGMemberController extends BaseFormController {
  SHGMemberEdit? shgMemberEdit;
  AddSHGMemberController({this.shgMemberEdit}) {
    baseEdit = shgMemberEdit;
    init();
  }

  @override
  String get docType => "SHG Members";

  @override
  String get storageKey => "SHG Members Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    if (baseEdit == null) {
      await submitFormWithFile(fieldValues);
    } else {
      await updateFormWithFile(baseEdit!.getId, fieldValues);
    }
    await PopupService.showSuccess(
      title: "Success",
      message: "Member ${baseEdit == null ? "created" : "edited"} successfully",
    );
    return "success";
  }

  @override
  void populateTabs(int index, dynamic fieldValues) {
    //No task
    return;
  }
}
