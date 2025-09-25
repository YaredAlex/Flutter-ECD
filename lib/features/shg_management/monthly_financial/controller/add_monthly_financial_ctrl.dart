import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/shg_management/monthly_financial/controller/edit_monthly_financial.dart';

class AddMonthlyFinancialController extends BaseFormController {
  MonthlyFinancialEdit? financialEdit;
  AddMonthlyFinancialController({this.financialEdit}) {
    baseEdit = financialEdit;
    init();
  }

  @override
  String get docType => "SHG Monthly Financials";

  @override
  String get storageKey => "SHG Monthly Financials Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    if (baseEdit == null) {
      await submitFormWithFile(fieldValues);
    } else {
      await updateFormWithFile(baseEdit!.getId, fieldValues);
    }
    await PopupService.showSuccess(
      title: "Success",
      message:
          "Monthly Financial ${baseEdit == null ? "created" : "edited"} successfully",
    );
    return "success";
  }

  @override
  void populateTabs(int index, dynamic fieldValues) {
    //No task
    return;
  }
}
