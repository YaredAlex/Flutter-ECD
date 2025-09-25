import 'package:ecd/common/abstact_base/base_edit.dart';
import 'package:ecd/common/abstact_base/base_model.dart';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/features/shg_management/monthly_financial/model/monthly_financial_model.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:get/get.dart';

class MonthlyFinancialEdit extends BaseEdit {
  final BaseModel? model;
  MonthlyFinancialEdit({this.model});

  factory MonthlyFinancialEdit.fromModel(SHGMonthlyFinancialModel model) {
    return MonthlyFinancialEdit(model: model);
  }
  @override
  void populateCustomFieldValue(
      String fieldname, Rx<FormValueView> formValueView) {
    if (model == null) return;
    Map<String, dynamic> fieldValues = model!.toJson();
    if (fieldValues.containsKey(fieldname)) {
      formValueView.value.setValue(
        List<Map<String, dynamic>>.from(
          (fieldValues[fieldname] ?? []) as List,
        ),
      );
    }
  }

  @override
  void populateFieldValues(Field f, Rxn<dynamic> fieldValue) {
    if (model == null) return;
    Map<String, dynamic> fieldValues = model!.toJson();
    if (fieldValues.containsKey(f.fieldname)) {
      fieldValue.value = fieldValues[f.fieldname];
    }
  }

  @override
  String get getId => model!.docName;
}
