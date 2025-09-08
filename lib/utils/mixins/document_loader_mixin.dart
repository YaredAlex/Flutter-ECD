import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';

mixin DocumentLoaderMixin {
  String get docType;
  Future<List<Map<String, dynamic>>> fetchDocMetaData() async {
    // final encodedDoctype = Uri.encodeQueryComponent(docType);
    var res = await ApiService().get("/method/frappe.desk.form.load.getdoctype",
        params: {"doctype": docType});
    List<dynamic> rawFields = res['docs'][0]['fields'];
    // debugPrint("Fields => docMetaData $rawFields");

    List<Map<String, dynamic>> fields =
        rawFields.map((e) => Map<String, dynamic>.from(e)).toList();
    return Future.value(fields);
  }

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

  Future<List<Map<String, dynamic>>> fetchSingleDocData(
      {required String name, String? doc}) async {
    var res = await ApiService()
        .get("/resource/${doc ?? docType}/$name", params: {"fields": '["*"]'});
    // debugPrint("fetch result is $res");
    // debugPrint("Data => docData ${res['data'].length}");
    List<dynamic> rawFields = res['data'];
    List<Map<String, dynamic>> data =
        rawFields.map((e) => Map<String, dynamic>.from(e)).toList();

    return Future.value(data);
  }

  Future<dynamic> deleteDocData(String id) async {
    var res = await ApiService().delete(
      "/resource/$docType/$id",
    );

    return Future.value(res);
  }
}
