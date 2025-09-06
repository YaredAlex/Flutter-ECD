import 'package:ecd/common/form/controller/base_form_controller.dart';

class RegisterChildController extends BaseFormController {
  RegisterChildController() {
    init("Child Profile");
  }

  @override
  String get docType => "Child Profile";

  @override
  String get storageKey => "Child Profile Form";
  @override
  String onSubmit() {
    //update this value when submitting
    isSubmitting.value = false;

    return "faild";
  }
}
