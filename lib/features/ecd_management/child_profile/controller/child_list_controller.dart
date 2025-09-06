import 'package:ecd/features/ecd_management/child_profile/model/child_profile.dart';
import 'package:ecd/features/ecd_management/child_profile/view/child_porfile_detail.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:get/get.dart';

class ChildListController extends BaseListController<ChildProfileModel> {
  @override
  String get storageKey => "Child Profile Data";

  @override
  String get docType => "Child Profile";

  @override
  List<ChildProfileModel> convert(List<Map<String, dynamic>> data) {
    return data
        .map((json) => ChildProfileModel.fromJson(
              json,
              onTap: () {
                Get.to(() => ChildProfileDetail());
              },
            ))
        .toList();
  }

  @override
  bool matchesQuery(ChildProfileModel item, String query) {
    return item.centerName.toLowerCase().contains(query.toLowerCase());
  }
}
