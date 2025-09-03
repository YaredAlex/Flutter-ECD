import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

mixin FieldStorageMixin {
  String _storageKey = "";

  set docType(String value) {
    _storageKey = value;
  }

  String get docType => _storageKey;

  Future<void> saveForm(
      List<Map<String, dynamic>> fields, String docType) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonData = jsonEncode(fields);
    await prefs.setString(docType, jsonData);
  }

  Future<List<Map<String, dynamic>>> loadFormStorage(String docType) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(docType);
    if (jsonString == null) return [];
    debugPrint("inside Loadfrom storage");
    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  Future<bool> hasForm(String storageKey) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(storageKey);
  }
}
