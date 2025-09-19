import 'package:ecd/common/abstact_base/base_model.dart';
import 'package:flutter/material.dart';

class ChildProfileModel extends BaseModel {
  final String name;
  final String centerName;

  // Child Info
  final String childFullName;
  final DateTime? dateOfBirth;
  final DateTime? creation;
  final String sex;
  final int? age;
  final DateTime? enrollmentDate;
  final String childStatus;

  // Father Info
  final String? fatherName;
  final String? fatherContact;
  final String? fatherOccupation;
  final String? fatherEducation;

  // Mother Info
  final String? motherName;
  final int? motherAge;
  final String? motherOccupation;
  final String? motherContact;
  final String? motherEducation;

  // Address Info
  final String? houseNumber;
  final String? zone;
  final String? region;
  final String? kebele;
  final String? woreda;

  // Vaccination Info
  final String? vaccinationAtBirth;
  final String? attachVaccinationCard;
  final String? hasSpecialNeeds;
  final String? specifySpecialNeed;
  final String? birthCertificateAvailable;
  final String? attachBirthCertificate;

  final VoidCallback? onTap;

  ChildProfileModel({
    required this.name,
    required this.centerName,
    this.creation,
    required this.childFullName,
    required this.dateOfBirth,
    required this.sex,
    this.age,
    required this.enrollmentDate,
    required this.childStatus,
    this.fatherName,
    this.fatherContact,
    this.fatherOccupation,
    this.fatherEducation,
    this.motherName,
    this.motherAge,
    this.motherOccupation,
    this.motherContact,
    this.motherEducation,
    this.houseNumber,
    this.zone,
    this.region,
    this.kebele,
    this.woreda,
    this.vaccinationAtBirth,
    this.attachVaccinationCard,
    this.hasSpecialNeeds,
    this.specifySpecialNeed,
    this.birthCertificateAvailable,
    this.attachBirthCertificate,
    this.onTap,
  });

  factory ChildProfileModel.fromJson(
    Map<String, dynamic> json, {
    VoidCallback? onTap,
  }) {
    return ChildProfileModel(
      name: json['name'] ?? '',
      centerName: json['center_name'],
      creation:
          json['creation'] != null ? DateTime.tryParse(json['creation']) : null,
      childFullName: json['child_full_name'],
      dateOfBirth: DateTime.tryParse(json['date_of_birth'] ?? ''),
      sex: json['sex'],
      age: json['age'] is int
          ? json['age']
          : int.tryParse(json['age']?.toString() ?? ''),
      enrollmentDate: DateTime.tryParse(json['enrollment_date'] ?? ''),
      childStatus: json['child_status'],
      fatherName: json['father_name'],
      fatherContact: json['father_contact'],
      fatherOccupation: json['father_occupation'],
      fatherEducation: json['father_education'],
      motherName: json['mother_name'],
      motherAge: json['mother_age'] is int
          ? json['mother_age']
          : int.tryParse(json['mother_age']?.toString() ?? ''),
      motherOccupation: json['mother_occupation'],
      motherContact: json['mother_contact'],
      motherEducation: json['mother_education'],
      houseNumber: json['house_number'],
      zone: json['zone'],
      region: json['region'],
      kebele: json['kebele'],
      woreda: json['woreda'],
      vaccinationAtBirth: json['vaccination_at_birth'],
      attachVaccinationCard: json['attach_vaccination_card'],
      hasSpecialNeeds: json['has_special_needs'],
      specifySpecialNeed: json['specify_special_need'],
      birthCertificateAvailable: json['birth_certificate_available'],
      attachBirthCertificate: json['attach_birth_certificate'],
      onTap: onTap,
    );
  }
  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'center_name': centerName,
      'creationg': creation,
      'child_full_name': childFullName,
      'date_of_birth': dateOfBirth?.toIso8601String(),
      'sex': sex,
      'age': age,
      'enrollment_date': enrollmentDate?.toIso8601String(),
      'child_status': childStatus,
      'father_name': fatherName,
      'father_contact': fatherContact,
      'father_occupation': fatherOccupation,
      'father_education': fatherEducation,
      'mother_name': motherName,
      'mother_age': motherAge,
      'mother_occupation': motherOccupation,
      'mother_contact': motherContact,
      'mother_education': motherEducation,
      'house_number': houseNumber,
      'zone': zone,
      'region': region,
      'kebele': kebele,
      'woreda': woreda,
      'vaccination_at_birth': vaccinationAtBirth,
      'attach_vaccination_card': attachVaccinationCard,
      'has_special_needs': hasSpecialNeeds,
      'specify_special_need': specifySpecialNeed,
      'birth_certificate_available': birthCertificateAvailable,
      'attach_birth_certificate': attachBirthCertificate,
    };
  }

  ChildProfileModel copyWith({
    String? name,
    String? centerName,
    String? childFullName,
    DateTime? dateOfBirth,
    String? sex,
    int? age,
    DateTime? enrollmentDate,
    String? childStatus,
    String? fatherName,
    String? fatherContact,
    String? fatherOccupation,
    String? fatherEducation,
    String? motherName,
    int? motherAge,
    String? motherOccupation,
    String? motherContact,
    String? motherEducation,
    String? houseNumber,
    String? zone,
    String? region,
    String? kebele,
    String? woreda,
    String? vaccinationAtBirth,
    String? attachVaccinationCard,
    String? hasSpecialNeeds,
    String? specifySpecialNeed,
    String? birthCertificateAvailable,
    String? attachBirthCertificate,
    VoidCallback? onTap,
  }) {
    return ChildProfileModel(
      name: name ?? this.name,
      centerName: centerName ?? this.centerName,
      childFullName: childFullName ?? this.childFullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      sex: sex ?? this.sex,
      age: age ?? this.age,
      enrollmentDate: enrollmentDate ?? this.enrollmentDate,
      childStatus: childStatus ?? this.childStatus,
      fatherName: fatherName ?? this.fatherName,
      fatherContact: fatherContact ?? this.fatherContact,
      fatherOccupation: fatherOccupation ?? this.fatherOccupation,
      fatherEducation: fatherEducation ?? this.fatherEducation,
      motherName: motherName ?? this.motherName,
      motherAge: motherAge ?? this.motherAge,
      motherOccupation: motherOccupation ?? this.motherOccupation,
      motherContact: motherContact ?? this.motherContact,
      motherEducation: motherEducation ?? this.motherEducation,
      houseNumber: houseNumber ?? this.houseNumber,
      zone: zone ?? this.zone,
      region: region ?? this.region,
      kebele: kebele ?? this.kebele,
      woreda: woreda ?? this.woreda,
      vaccinationAtBirth: vaccinationAtBirth ?? this.vaccinationAtBirth,
      attachVaccinationCard:
          attachVaccinationCard ?? this.attachVaccinationCard,
      hasSpecialNeeds: hasSpecialNeeds ?? this.hasSpecialNeeds,
      specifySpecialNeed: specifySpecialNeed ?? this.specifySpecialNeed,
      birthCertificateAvailable:
          birthCertificateAvailable ?? this.birthCertificateAvailable,
      attachBirthCertificate:
          attachBirthCertificate ?? this.attachBirthCertificate,
      onTap: onTap ?? this.onTap,
    );
  }

  String getAddress() {
    return "${this.region ?? ""} ${this.zone ?? ""} ${this.woreda ?? ""}";
  }

  @override
  String get docName => name;
}
