import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:get/get.dart';

class VisitListController extends BaseListController<VisitModel> {
  VisitListController() {
    initializeData();
  }

  RxList<VisitModel> data = <VisitModel>[].obs;
  @override
  String get storageKey => "ECD Monthly Visit Data";

  @override
  String get docType => "ECD Monthly Visit";

  @override
  List<VisitModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => VisitModel.fromJson(json)).toList();
  }

  @override
  bool matchesQuery(VisitModel item, String query) {
    return item.centerName.toLowerCase().contains(query.toLowerCase());
  }

  @override
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  }) {
    return (a, b) {
      int result;
      a = a as VisitModel;
      b = b as VisitModel;
      if (sortByDate) {
        // Compare by date
        if (a.visitDate != null && b.visitDate != null) {
          result = a.visitDate!.compareTo(b.visitDate!);
        } else if (a.visitDate == null && b.visitDate == null) {
          result = 0;
        } else if (a.visitDate == null) {
          result = -1;
        } else {
          result = 1;
        }
      } else {
        // Compare by name (case insensitive)
        result = a.name.toLowerCase().compareTo(b.name.toLowerCase());
      }

      // Flip if descending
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
