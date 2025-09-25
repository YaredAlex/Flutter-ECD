import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/shg_management/monthly_financial/model/monthly_financial_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';

class MonthlyFinancialListController
    extends BaseListController<SHGMonthlyFinancialModel> {
  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "SHG Monthly Financials Data";

  @override
  String get docType => "SHG Monthly Financials";

  @override
  List<SHGMonthlyFinancialModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => SHGMonthlyFinancialModel.fromJson(json)).toList();
  }

  @override
  bool matchesQuery(SHGMonthlyFinancialModel item, String query) {
    return item.shg.toLowerCase().contains(query.toLowerCase());
  }

  @override
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  }) {
    return (a, b) {
      int result;
      a = a as SHGMonthlyFinancialModel;
      b = b as SHGMonthlyFinancialModel;
      if (sortByDate) {
        // Compare by date
        if (a.recordedOn != null && b.recordedOn != null) {
          result = a.recordedOn!.compareTo(b.recordedOn!);
        } else if (a.recordedOn == null && b.recordedOn == null) {
          result = 0;
        } else if (a.recordedOn == null) {
          result = -1;
        } else {
          result = 1;
        }
      } else {
        result = a.shg.toLowerCase().compareTo(b.shg.toLowerCase());
      }

      return ascending ? result : -result;
    };
  }

  @override
  // TODO: implement getFilterFields
  List<FilterField> get getFilterFields => [
        FilterField(
            label: "Region", options: ["Region 1", "Region 2", "Region 3"]),
        FilterField(label: "Wereda", options: ["Wereda A", "Wereda B"]),
        FilterField(label: "Kebele", options: ["Kebele X", "Kebele Y"]),
        FilterField(label: "Partner", options: ["Partner 1", "Partner 2"]),
        FilterField(label: "Status", options: ["Active", "Inactive"]),
      ];
}
