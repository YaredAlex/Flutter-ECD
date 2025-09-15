import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/parenting_sessions/facilitators/model/parenting_facilitator_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';

class ParentingFacilitatorController
    extends BaseListController<ParentingFacilitatorModel> {
  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "Parenting Facilitators Data";

  @override
  String get docType => "Parenting Facilitators";

  @override
  List<ParentingFacilitatorModel> convert(List<Map<String, dynamic>> data) {
    return data
        .map((json) => ParentingFacilitatorModel.fromJson(json))
        .toList();
  }

  @override
  bool matchesQuery(ParentingFacilitatorModel item, String query) {
    return item.fullName.toLowerCase().contains(query.toLowerCase());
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
