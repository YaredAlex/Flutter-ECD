import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendace_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';

class AttendancesListController extends BaseListController<AttendanceModel> {
  AttendancesListController() {
    initializeData();
  }

  @override
  String get storageKey => "Attendance Tracking Data";

  @override
  String get docType => "Attendance Tracking";

  @override
  List<AttendanceModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => AttendanceModel.fromJson(json)).toList();
  }

  @override
  bool matchesQuery(AttendanceModel item, String query) {
    return item.ecdCenter.toLowerCase().contains(query.toLowerCase());
  }

  @override
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  }) {
    return (a, b) {
      int result;
      a = a as AttendanceModel;
      b = b as AttendanceModel;
      if (sortByDate) {
        // Compare by date
        result = a.date.compareTo(b.date);
      } else {
        // Compare by name (case insensitive)
        result = a.ecdCenter.toLowerCase().compareTo(b.ecdCenter.toLowerCase());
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
