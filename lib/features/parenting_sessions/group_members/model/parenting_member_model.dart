import 'package:ecd/common/abstact_base/base_model.dart';

class ParentingMemberModel extends BaseModel {
  final String name; // required
  final String parentingGroup; // required
  final String? ecdCenter;
  final String? fullName;
  final String? sex;
  final String? phoneNumber;
  final String? status;
  final int? totalChildrenUnder7;
  final int? numberMaleChildren;
  final int? femaleUnder7;
  final String? region;
  final String? zone;
  final String? woreda;
  final String? kebele;
  final String? addressVillage;
  final DateTime creation; // required

  ParentingMemberModel({
    required this.name,
    required this.parentingGroup,
    required this.creation,
    this.ecdCenter,
    this.fullName,
    this.sex,
    this.phoneNumber,
    this.status,
    this.totalChildrenUnder7,
    this.numberMaleChildren,
    this.femaleUnder7,
    this.region,
    this.zone,
    this.woreda,
    this.kebele,
    this.addressVillage,
  });

  factory ParentingMemberModel.fromJson(Map<String, dynamic> json) {
    return ParentingMemberModel(
      name: json['name'] as String,
      parentingGroup: json['parenting_group'] as String,
      creation: DateTime.parse(json['creation'] as String),
      ecdCenter: json['ecd_center'] as String?,
      fullName: json['full_name'] as String?,
      sex: json['sex'] as String?,
      phoneNumber: json['phone_number'] as String?,
      status: json['status'],
      totalChildrenUnder7:
          json['total_number_of_children_under_7_optional'] as int?,
      numberMaleChildren: json['number_of_male_children_optional'] as int?,
      femaleUnder7: json['female_under_7'] as int?,
      region: json['region'] as String?,
      zone: json['zone'] as String?,
      woreda: json['woreda'] as String?,
      kebele: json['kebele'] as String?,
      addressVillage: json['address_village'] as String?,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'parenting_group': parentingGroup,
      'creation': creation.toIso8601String(),
      'ecd_center': ecdCenter,
      'full_name': fullName,
      'sex': sex,
      'phone_number': phoneNumber,
      'status': status,
      'total_number_of_children_under_7_optional': totalChildrenUnder7,
      'number_of_male_children_optional': numberMaleChildren,
      'female_under_7': femaleUnder7,
      'region': region,
      'zone': zone,
      'woreda': woreda,
      'kebele': kebele,
      'address_village': addressVillage,
    };
  }

  ParentingMemberModel copyWith({
    String? name,
    String? parentingGroup,
    DateTime? creation,
    String? ecdCenter,
    String? fullName,
    String? sex,
    String? phoneNumber,
    int? totalChildrenUnder7,
    int? numberMaleChildren,
    int? femaleUnder7,
    String? region,
    String? zone,
    String? woreda,
    String? kebele,
    String? addressVillage,
  }) {
    return ParentingMemberModel(
      name: name ?? this.name,
      parentingGroup: parentingGroup ?? this.parentingGroup,
      creation: creation ?? this.creation,
      ecdCenter: ecdCenter ?? this.ecdCenter,
      fullName: fullName ?? this.fullName,
      sex: sex ?? this.sex,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      totalChildrenUnder7: totalChildrenUnder7 ?? this.totalChildrenUnder7,
      numberMaleChildren: numberMaleChildren ?? this.numberMaleChildren,
      femaleUnder7: femaleUnder7 ?? this.femaleUnder7,
      region: region ?? this.region,
      zone: zone ?? this.zone,
      woreda: woreda ?? this.woreda,
      kebele: kebele ?? this.kebele,
      addressVillage: addressVillage ?? this.addressVillage,
    );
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
  // TODO: implement docName
  String get docName => name;
}
