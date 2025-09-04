import 'package:flutter/material.dart';

class CenterDetailModel {
  final String name;
  final String centerName;
  final String location;
  final String status;
  final VoidCallback? onTap;
  final String? facilitatorName;
  final double? numberOfChildren;
  final DateTime? startData;
  final List<String>? images;

  CenterDetailModel({
    required this.name,
    required this.centerName,
    required this.location,
    this.status = "Active",
    this.onTap,
    this.facilitatorName,
    this.numberOfChildren,
    this.startData,
    this.images,
  });

  factory CenterDetailModel.fromJson(
    Map<String, dynamic> json, {
    VoidCallback? onTap,
  }) {
    return CenterDetailModel(
      name: json['name'],
      centerName: json['center_name']?.toString() ?? '',
      location:
          "${json['region'] ?? ""} ${json['zone'] ?? ""} ${json['kebele'] ?? ""}",
      status: json['status'],
      startData: DateTime.tryParse(json['start_date']),
      onTap: onTap,
    );
  }

  /// Convert to JSON-serializable map (onTap is omitted because it can't be serialized).
  Map<String, dynamic> toJson() => {
        'title': centerName,
        'location': location,
        'Active': status,
      };

  CenterDetailModel copyWith({
    String? name,
    String? centerName,
    String? location,
    String? status,
    VoidCallback? onTap,
  }) {
    return CenterDetailModel(
      name: name ?? this.name,
      centerName: centerName ?? this.centerName,
      location: location ?? this.location,
      status: status ?? this.status,
      onTap: onTap ?? this.onTap,
    );
  }
}
