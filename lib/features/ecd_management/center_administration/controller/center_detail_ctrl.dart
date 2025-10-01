import 'package:ecd/features/ecd_management/center_administration/model/center_detail.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CenterDetailController extends GetxController {
  final CenterDetailModel center;
  RxBool isLoading = false.obs;
  final docType = "ECD Center";
  CenterDetailController({required this.center});
  @override
  void onInit() {
    super.onInit();
    fetchImage();
  }

  Future<void> fetchImage() async {
    debugPrint("fetching image");
    try {
      isLoading.value = true;
      final res = await ApiService().get("/resource/File", params: {
        "fields": '["*"]',
        "filters":
            '[["attached_to_doctype","=","$docType"],["attached_to_name","=","${center.name}"]]'
      });
      debugPrint("fetching image type$res");
      center.images = List<Map<String, dynamic>>.from(res['data']);
    } catch (e) {
      isLoading.value = false;
      showApiError("$e");
    } finally {
      isLoading.value = false;
    }
  }
}
