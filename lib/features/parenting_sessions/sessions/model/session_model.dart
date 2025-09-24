import 'package:ecd/common/abstact_base/base_model.dart';

class ParentingSessionModel extends BaseModel {
  final String name;
  final String parentingGroup;
  final DateTime sessionDate;
  final String facilitator;
  List<ParticipantModel> participants;
  final int totalParentsPresent;
  final int totalParentsAbsent;
  final int totalEngagementInstances;

  ParentingSessionModel({
    required this.name,
    required this.parentingGroup,
    required this.sessionDate,
    required this.facilitator,
    required this.participants,
    required this.totalParentsPresent,
    required this.totalParentsAbsent,
    required this.totalEngagementInstances,
  });

  factory ParentingSessionModel.fromJson(Map<String, dynamic> json) {
    return ParentingSessionModel(
      name: json['name'] ?? '',
      parentingGroup: json['parenting_group'] ?? '',
      sessionDate:
          DateTime.tryParse(json['session_date'] ?? '') ?? DateTime.now(),
      facilitator: json['facilitator'] ?? '',
      participants: (json['participants'] as List<dynamic>? ?? [])
          .map((p) => ParticipantModel.fromJson(p))
          .toList(),
      totalParentsPresent: (json['total_parents_present'] is int)
          ? json['total_parents_present']
          : int.tryParse(json['total_parents_present']?.toString() ?? '0') ?? 0,
      totalParentsAbsent: (json['total_parents_absent'] is int)
          ? json['total_parents_absent']
          : int.tryParse(json['total_parents_absent']?.toString() ?? '0') ?? 0,
      totalEngagementInstances: (json['total_engagement_instances'] is int)
          ? json['total_engagement_instances']
          : int.tryParse(
                  json['total_engagement_instances']?.toString() ?? '0') ??
              0,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'parenting_group': parentingGroup,
      'session_date': sessionDate.toIso8601String(),
      'facilitator': facilitator,
      'participants': participants.map((p) => p.toJson()).toList(),
      'total_parents_present': totalParentsPresent,
      'total_parents_absent': totalParentsAbsent,
      'total_engagement_instances': totalEngagementInstances,
    };
  }

  @override
  String get docName => name;
}

class ParticipantModel extends BaseModel {
  final String parent1;
  final String id;
  final int numOfChildren;
  final String attendance;
  final int engagementMale;
  final int engagementFemale;
  final String? fullName;

  ParticipantModel({
    required this.parent1,
    this.fullName,
    required this.id,
    required this.numOfChildren,
    required this.attendance,
    required this.engagementMale,
    required this.engagementFemale,
  });

  factory ParticipantModel.fromJson(Map<String, dynamic> json) {
    return ParticipantModel(
      parent1: json['parent1'] ?? '',
      fullName: json['full_name'],
      id: json['id'] ?? json['name'] ?? '',
      numOfChildren: (json['total_number_of_children_under_7_optional'] is int)
          ? json['total_number_of_children_under_7_optional']
          : int.tryParse(json['total_number_of_children_under_7_optional']
                      ?.toString() ??
                  '0') ??
              0,
      attendance: json['attendance'] ?? 'Present',
      engagementMale: (json['engagement_male'] is int)
          ? json['engagement_male']
          : int.tryParse(json['engagement_male']?.toString() ?? '0') ?? 0,
      engagementFemale: (json['engagement_female'] is int)
          ? json['engagement_female']
          : int.tryParse(json['engagement_female']?.toString() ?? '0') ?? 0,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'parent1': parent1,
      'name': id,
      'num_of_children': numOfChildren,
      'attendance': attendance,
      'engagement_male': engagementMale,
      'engagement_female': engagementFemale,
    };
  }

  ParticipantModel copyWith({
    String? parent1,
    String? fullName,
    String? id,
    int? numOfChildren,
    String? attendance,
    int? engagementMale,
    int? engagementFemale,
  }) {
    return ParticipantModel(
      parent1: parent1 ?? this.parent1,
      fullName: this.fullName,
      id: id ?? this.id,
      numOfChildren: numOfChildren ?? this.numOfChildren,
      attendance: attendance ?? this.attendance,
      engagementMale: engagementMale ?? this.engagementMale,
      engagementFemale: engagementFemale ?? this.engagementFemale,
    );
  }

  @override
  String get docName => id;
}
