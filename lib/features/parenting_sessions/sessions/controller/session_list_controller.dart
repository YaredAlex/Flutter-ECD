import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';

class SessionListController extends BaseListController<ParentingSessionModel> {
  SessionListController() {
    initializeData();
  }

  @override
  String get storageKey => "Attendance Tracking Data";

  @override
  String get docType => "Attendance Tracking";

  @override
  List<ParentingSessionModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => ParentingSessionModel.fromJson(json)).toList();
  }

  @override
  bool matchesQuery(ParentingSessionModel item, String query) {
    return item.parentingGroup.toLowerCase().contains(query.toLowerCase());
  }

  @override
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  }) {
    return (a, b) {
      int result;
      a = a as ParentingSessionModel;
      b = b as ParentingSessionModel;
      if (sortByDate) {
        result = a.sessionDate.compareTo(b.sessionDate);
      } else {
        result = a.parentingGroup
            .toLowerCase()
            .compareTo(b.parentingGroup.toLowerCase());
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
