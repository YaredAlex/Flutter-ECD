import 'dart:convert';
import 'package:ecd/utils/parser/field.dart';
import 'package:shared_preferences/shared_preferences.dart';

mixin FieldStorageMixin {
  String get storageKey;

  Future<void> saveForm(List<Field> fields) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonData = jsonEncode(fields.map((f) => f.toJson()).toList());
    await prefs.setString(storageKey, jsonData);
  }

  Future<List<Field>> loadFormStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(storageKey);

    if (jsonString == null) return [];

    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.map((item) => Field.fromJson(item)).toList();
  }

  Future<void> saveDocData(List<Map<String, dynamic>> fields) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonData = jsonEncode(fields);
    await prefs.setString(storageKey, jsonData);
  }

  Future<List<Map<String, dynamic>>> loadDocDataStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(storageKey);
    if (jsonString == null) return [];
    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  Future<void> removeFormStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final removed = await prefs.remove(storageKey);
    // if (removed) {
    //   debugPrint("Form storage for $storageKey removed successfully.");
    // } else {
    //   debugPrint("No form storage found for $storageKey to remove.");
    // }
  }

  Future<bool> hasData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(storageKey);
  }
}
