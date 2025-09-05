import 'package:ecd/common/form/controller/base_form_controller.dart';

class CreateCenterController extends BaseFormController {
  CreateCenterController() {
    init("ECD Center");
  }

  @override
  String get docType => "ECD Center";

  @override
  String get storageKey => "ECD Center Form";
  @override
  String onSubmit() {
    //update this value when submitting
    isSubmitting.value = false;

    return "faild";
  }
  
}
