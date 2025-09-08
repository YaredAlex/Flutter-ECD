import 'package:ecd/utils/mixins/document_loader_mixin.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';

mixin FieldSerializerMixin on DocumentLoaderMixin {
  List<Field> fromJsonToList(List<Map<String, dynamic>> jsonData) {
    //check if provided data is valid json
    List<Field> fields = (jsonData).map((f) {
      return Field.fromJson(f);
    }).toList();

    return fields;
  }

  Future<List<Field>> fromJsonToListWithOptionsFetch(
    List<Map<String, dynamic>> jsonData,
  ) async {
    List<String> linkFields = ['Link', 'TableMultiSelect'];
    List<Field> fields = [];

    for (final f in jsonData) {
      if (linkFields.contains(f['fieldtype'])) {
        try {
          final res = await fetchDocData(doc: f['options']);
          // debugPrint("Fetched options for ${f['fieldname']}: $res");
          // (json['options'] as List?)?.map((e) => e.toString()).toList()
          f['optionsData'] =
              res.map<String>((r) => r['name'].toString()).toList();
        } catch (e) {
          debugPrint("Error fetching options for ${f['fieldname']}: $e");
        }
      }

      fields.add(Field.fromJson(f));
      // debugPrint('${fields.last}');
    }

    return fields;
  }
}
