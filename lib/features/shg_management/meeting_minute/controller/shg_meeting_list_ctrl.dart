import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/shg_management/meeting_minute/model/shg_meeting_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';

class SHGMeetingListController extends BaseListController<SHGMeetingModel> {
  SHGMeetingListController() {
    initializeData();
  }

  @override
  String get storageKey => "SHG Weekly Meeting Data";

  @override
  String get docType => "SHG Weekly Meeting";

  @override
  List<SHGMeetingModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => SHGMeetingModel.fromJson(json)).toList();
  }

  @override
  bool matchesQuery(SHGMeetingModel item, String query) {
    return item.shg.toLowerCase().contains(query.toLowerCase());
  }

  @override
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  }) {
    return (a, b) {
      int result;
      a = a as SHGMeetingModel;
      b = b as SHGMeetingModel;
      if (sortByDate) {
        result = a.meetingDate.compareTo(b.meetingDate);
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
