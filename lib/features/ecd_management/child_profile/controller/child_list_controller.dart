import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/ecd_management/child_profile/model/child_profile.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:get/get.dart';

class ChildListController extends BaseListController<ChildProfileModel> {
  ChildListController() {
    initializeData();
  }

  @override
  String get storageKey => "Child Profile Data";

  @override
  String get docType => "Child Profile";

  @override
  List<ChildProfileModel> convert(List<Map<String, dynamic>> data) {
    return data
        .map((json) => ChildProfileModel.fromJson(
              json,
            ))
        .toList();
  }

  @override
  bool matchesQuery(ChildProfileModel item, String query) {
    return item.centerName.toLowerCase().contains(query.toLowerCase());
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
