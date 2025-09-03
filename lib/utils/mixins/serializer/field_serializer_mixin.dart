import 'package:ecd/utils/parser/field.dart';

mixin FieldSerializerMixin {
  List<Field> fromJsonToList(List<Map<String, dynamic>> jsonData) {
    //check if provided data is valid json
    List<Field> fields = (jsonData).map((f) => Field.fromJson(f)).toList();

    return fields;
  }
}
