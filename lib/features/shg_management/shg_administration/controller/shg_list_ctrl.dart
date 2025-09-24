import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/shg_management/shg_administration/model/shg_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';

class SHGListController extends BaseListController<SHGModel> {
  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "Self Help Group Data";

  @override
  String get docType => "Self Help Group";

  @override
  List<SHGModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => SHGModel.fromJson(json)).toList();
  }

  @override
  bool matchesQuery(SHGModel item, String query) {
    return item.shgName.toLowerCase().contains(query.toLowerCase());
  }

  @override
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  }) {
    return (a, b) {
      int result;
      a = a as SHGModel;
      b = b as SHGModel;
      if (sortByDate) {
        // Compare by date
        if (a.formationDate != null && b.formationDate != null) {
          result = a.formationDate!.compareTo(b.formationDate!);
        } else if (a.formationDate == null && b.formationDate == null) {
          result = 0;
        } else if (a.formationDate == null) {
          result = -1;
        } else {
          result = 1;
        }
      } else {
        result = a.shgName.toLowerCase().compareTo(b.shgName.toLowerCase());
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
