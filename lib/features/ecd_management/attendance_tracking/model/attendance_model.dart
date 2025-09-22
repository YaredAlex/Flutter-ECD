import 'package:ecd/common/abstact_base/base_model.dart';

class AttendanceModel extends BaseModel {
  final String name;
  final String ecdCenter;
  final List<ChildAttendanceModel> child;
  final DateTime date;
  final String submittedBy;
  final String? remark;

  AttendanceModel({
    required this.name,
    required this.ecdCenter,
    required this.child,
    required this.date,
    required this.submittedBy,
    this.remark,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      name: json['name'],
      ecdCenter: json['ecd_center'] ?? '',
      child: (json['child'] as List<dynamic>? ?? [])
          .map((c) => ChildAttendanceModel.fromJson(c))
          .toList(),
      date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
      submittedBy: json['submitted_by'] ?? '',
      remark: json['remark'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'ecd_center': ecdCenter,
      'child': child.map((c) => c.toJson()).toList(),
      'date': date.toIso8601String(),
      'submitted_by': submittedBy,
      'remark': remark,
    };
  }

  @override
  String get docName => name;
}

class ChildAttendanceModel extends BaseModel {
  final String fullName;
  final String id;
  final String sex;
  final int age;
  final String status;

  ChildAttendanceModel({
    required this.fullName,
    required this.id,
    required this.sex,
    required this.age,
    required this.status,
  });

  factory ChildAttendanceModel.fromJson(Map<String, dynamic> json) {
    return ChildAttendanceModel(
      fullName: json['full_name'] ?? json['child_full_name'] ?? '',
      id: json['id'] ?? json['name'] ?? '',
      sex: json['sex'] ?? '',
      age: (json['age'] is int)
          ? json['age']
          : int.tryParse(json['age']?.toString() ?? '0') ?? 0,
      status: json['status'] ?? 'Present',
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'id': id,
      'sex': sex,
      'age': age,
      'status': status,
    };
  }

  ChildAttendanceModel copyWith({
    String? fullName,
    String? id,
    String? sex,
    int? age,
    String? status,
  }) {
    return ChildAttendanceModel(
      fullName: fullName ?? this.fullName,
      id: id ?? this.id,
      sex: sex ?? this.sex,
      age: age ?? this.age,
      status: status ?? this.status,
    );
  }

  @override
  String get docName => id;
}
