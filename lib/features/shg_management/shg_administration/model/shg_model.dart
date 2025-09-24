import 'package:ecd/common/abstact_base/base_model.dart';

class SHGModel extends BaseModel {
  final String name;
  final String shgName;
  final String ecdCenter;
  final String localPartners;
  final DateTime formationDate;
  final String contactPersonName;
  final String contactPersonPhone;
  final int initialNumberMembers;
  final double minimumWeeklySaving;
  final String groupGoal;
  final String region;
  final String zone;
  final String woreda;
  final String kebele;
  String? status;

  SHGModel(
      {required this.name,
      required this.shgName,
      required this.ecdCenter,
      required this.localPartners,
      required this.formationDate,
      required this.contactPersonName,
      required this.contactPersonPhone,
      required this.initialNumberMembers,
      required this.minimumWeeklySaving,
      required this.groupGoal,
      required this.region,
      required this.zone,
      required this.woreda,
      required this.kebele,
      this.status});

  factory SHGModel.fromJson(Map<String, dynamic> json) {
    return SHGModel(
      name: json['name'] ?? '',
      shgName: json['shg_name'] ?? '',
      ecdCenter: json['ecd_center'] ?? '',
      localPartners: json['local_partners'] ?? '',
      formationDate:
          DateTime.tryParse(json['formation_date'] ?? '') ?? DateTime.now(),
      contactPersonName: json['contact_person_name'] ?? '',
      contactPersonPhone: json['contact_person_phone'] ?? '',
      initialNumberMembers: (json['initial_number_members'] is int)
          ? json['initial_number_members']
          : int.tryParse(json['initial_number_members']?.toString() ?? '0') ??
              0,
      minimumWeeklySaving: (json['minimum_weekly_saving'] is double)
          ? json['minimum_weekly_saving']
          : double.tryParse(
                  json['minimum_weekly_saving']?.toString() ?? '0.0') ??
              0.0,
      groupGoal: json['group_goal'] ?? '',
      region: json['region'] ?? '',
      zone: json['zone'] ?? '',
      woreda: json['woreda'] ?? '',
      kebele: json['kebele'] ?? '',
      status: json['status'] ?? 'Active',
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'shg_name': shgName,
      'ecd_center': ecdCenter,
      'local_partners': localPartners,
      'formation_date': formationDate.toIso8601String(),
      'contact_person_name': contactPersonName,
      'contact_person_phone': contactPersonPhone,
      'initial_number_members': initialNumberMembers,
      'minimum_weekly_saving': minimumWeeklySaving,
      'group_goal': groupGoal,
      'region': region,
      'zone': zone,
      'woreda': woreda,
      'kebele': kebele,
      'status': status
    };
  }

  String getAddress() {
    return [
      region,
      zone,
      woreda,
      kebele,
    ].where((e) => e != null && e.isNotEmpty).join(", ");
  }

  @override
  String get docName => name;
}
