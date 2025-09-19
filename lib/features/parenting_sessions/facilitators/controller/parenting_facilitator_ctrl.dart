import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/features/parenting_sessions/facilitators/model/parenting_facilitator_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:ecd/utils/services/api_service.dart';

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
  Future<List<Map<String, dynamic>>> fetchDocData({String? doc}) async {
    var res = await ApiService()
        .get("/resource/${doc ?? docType}", params: {"fields": '["*"]'});
    // debugPrint("fetch result is $res");
    // debugPrint("Data => docData ${res['data'].length}");
    List<dynamic> rawFields = res['data'];
    List<Map<String, dynamic>> data =
        rawFields.map((e) => Map<String, dynamic>.from(e)).toList();

    return Future.value(data);
  }

  @override
  bool matchesQuery(ParentingFacilitatorModel item, String query) {
    return item.fullName.toLowerCase().contains(query.toLowerCase());
  }

  @override
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  }) {
    return (a, b) {
      int result;
      a = a as ParentingFacilitatorModel;
      b = b as ParentingFacilitatorModel;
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
