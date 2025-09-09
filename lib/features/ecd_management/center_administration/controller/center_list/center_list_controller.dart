import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/ecd_management/center_administration/model/center_detail.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';

class CenterListController extends BaseListController<CenterDetailModel> {
  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "ECD Center Data";

  @override
  String get docType => "ECD Center";

  @override
  List<CenterDetailModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => CenterDetailModel.fromJson(json)).toList();
  }

  @override
  bool matchesQuery(CenterDetailModel item, String query) {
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
