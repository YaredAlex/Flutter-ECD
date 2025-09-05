import 'package:ecd/features/ecd_management/center_administration/model/center_detail.dart';
import 'package:ecd/features/ecd_management/center_administration/view/center_detail/center_detail.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:get/get.dart';

class CenterListController extends BaseListController<CenterDetailModel> {
  @override
  String get storageKey => "ECD Center Data";

  @override
  String get docType => "ECD Center";

  @override
  List<CenterDetailModel> convert(List<Map<String, dynamic>> data) {
    return data
        .map((json) => CenterDetailModel.fromJson(
              json,
              onTap: () {
                Get.to(() => CenterDetail());
              },
            ))
        .toList();
  }

  @override
  bool matchesQuery(CenterDetailModel item, String query) {
    return item.centerName.toLowerCase().contains(query.toLowerCase());
  }
}
