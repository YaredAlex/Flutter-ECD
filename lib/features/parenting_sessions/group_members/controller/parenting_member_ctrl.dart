import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/parenting_sessions/group_members/model/parenting_member_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';

class ParentingMemberController
    extends BaseListController<ParentingMemberModel> {
  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "Parenting Group Member Data";

  @override
  String get docType => "Parenting Group Member";

  @override
  List<ParentingMemberModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => ParentingMemberModel.fromJson(json)).toList();
  }

  @override
  bool matchesQuery(ParentingMemberModel item, String query) {
    return item.fullName!.toLowerCase().contains(query.toLowerCase());
  }

  @override
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  }) {
    return (a, b) {
      int result;
      a = a as ParentingMemberModel;
      b = b as ParentingMemberModel;
      if (sortByDate) {
        // Compare by date
        if (a.creation != null && b.creation != null) {
          result = a.creation!.compareTo(b.creation!);
        } else if (a.creation == null && b.creation == null) {
          result = 0;
        } else if (a.creation == null) {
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
