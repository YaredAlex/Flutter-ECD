import 'package:ecd/common/abstact_base/base_model.dart';

class SHGMeetingModel extends BaseModel {
  final String name;
  final String shg;
  final int meetingNumber;
  final DateTime meetingDate;
  final String meetingLocation;
  final String weeklyModerator;
  List<SHGAttendanceModel> attendance;
  final int totalMembersPresent;
  final int totalMembersAbsent;
  final double totalWeeklySaving;

  SHGMeetingModel({
    required this.name,
    required this.shg,
    required this.meetingNumber,
    required this.meetingDate,
    required this.meetingLocation,
    required this.weeklyModerator,
    required this.attendance,
    required this.totalMembersPresent,
    required this.totalMembersAbsent,
    required this.totalWeeklySaving,
  });

  factory SHGMeetingModel.fromJson(Map<String, dynamic> json) {
    return SHGMeetingModel(
      name: json['name'] ?? '',
      shg: json['shg'] ?? '',
      meetingNumber: (json['meeting_number'] is int)
          ? json['meeting_number']
          : int.tryParse(json['meeting_number']?.toString() ?? '0') ?? 0,
      meetingDate:
          DateTime.tryParse(json['meeting_date'] ?? '') ?? DateTime.now(),
      meetingLocation: json['meeting_location'] ?? '',
      weeklyModerator: json['weekly_moderator'] ?? '',
      attendance: (json['attendance'] as List<dynamic>? ?? [])
          .map((a) => SHGAttendanceModel.fromJson(a))
          .toList(),
      totalMembersPresent: (json['total_members_present'] is int)
          ? json['total_members_present']
          : int.tryParse(json['total_members_present']?.toString() ?? '0') ?? 0,
      totalMembersAbsent: (json['total_members_absent'] is int)
          ? json['total_members_absent']
          : int.tryParse(json['total_members_absent']?.toString() ?? '0') ?? 0,
      totalWeeklySaving: _toDouble(json['total_weekly_saving']),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'shg': shg,
      'meeting_number': meetingNumber,
      'meeting_date': meetingDate.toIso8601String(),
      'meeting_location': meetingLocation,
      'weekly_moderator': weeklyModerator,
      'attendance': attendance.map((a) => a.toJson()).toList(),
      'total_members_present': totalMembersPresent,
      'total_members_absent': totalMembersAbsent,
      'total_weekly_saving': totalWeeklySaving,
    };
  }

  SHGMeetingModel copyWith({
    String? shg,
    int? meetingNumber,
    DateTime? meetingDate,
    String? meetingLocation,
    String? weeklyModerator,
    List<SHGAttendanceModel>? attendance,
    int? totalMembersPresent,
    int? totalMembersAbsent,
    double? totalWeeklySaving,
  }) {
    return SHGMeetingModel(
      name: name,
      shg: shg ?? this.shg,
      meetingNumber: meetingNumber ?? this.meetingNumber,
      meetingDate: meetingDate ?? this.meetingDate,
      meetingLocation: meetingLocation ?? this.meetingLocation,
      weeklyModerator: weeklyModerator ?? this.weeklyModerator,
      attendance: attendance ?? this.attendance,
      totalMembersPresent: totalMembersPresent ?? this.totalMembersPresent,
      totalMembersAbsent: totalMembersAbsent ?? this.totalMembersAbsent,
      totalWeeklySaving: totalWeeklySaving ?? this.totalWeeklySaving,
    );
  }

  @override
  String get docName => name;

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }
}

class SHGAttendanceModel extends BaseModel {
  final String id;
  final String member;
  final String attendanceStatus;
  final double weeklySavingPaid;

  SHGAttendanceModel({
    required this.id,
    required this.member,
    required this.attendanceStatus,
    required this.weeklySavingPaid,
  });

  factory SHGAttendanceModel.fromJson(Map<String, dynamic> json) {
    return SHGAttendanceModel(
      id: json['id'] ?? json['name'] ?? '',
      member: json['member'] ?? '',
      attendanceStatus: json['attendance_status'] ?? '',
      weeklySavingPaid: SHGMeetingModel._toDouble(json['weekly_saving_paid']),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'member': member,
      'attendance_status': attendanceStatus,
      'weekly_saving_paid': weeklySavingPaid,
    };
  }

  SHGAttendanceModel copyWith({
    String? id,
    String? member,
    String? attendanceStatus,
    double? weeklySavingPaid,
  }) {
    return SHGAttendanceModel(
      id: id ?? this.id,
      member: member ?? this.member,
      attendanceStatus: attendanceStatus ?? this.attendanceStatus,
      weeklySavingPaid: weeklySavingPaid ?? this.weeklySavingPaid,
    );
  }

  @override
  String get docName => id;
}
