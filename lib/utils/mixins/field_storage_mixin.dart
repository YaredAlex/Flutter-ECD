import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

mixin FieldStorageMixin {
  String get storageKey;

  Future<void> saveForm(List<Map<String, dynamic>> fields) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonData = jsonEncode(fields);
    await prefs.setString(storageKey, jsonData);
  }

  Future<List<Map<String, dynamic>>> loadFormStorage() async {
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
