import 'package:ecd/common/abstact_base/base_model.dart';

class SHGMemberModel extends BaseModel {
  final String name;
  final String fullName;
  final int age;
  final DateTime joiningDate;
  final String martialStatus;
  final String group;
  final String educationalStatus;
  final String hasIncomeSource;
  final String estimateMonthlyIncome;
  final int maleChildren;
  final int femaleChildren;
  final int childrenInSchool;
  final int totalFamilySize;
  final String chronicIllnessHousehold;
  final String mealsPerDay;
  final String accessToHealthServices;
  final String otherNotes;
  final String individualGoal;
  String? status;
  SHGMemberModel(
      {required this.name,
      required this.fullName,
      required this.age,
      required this.joiningDate,
      required this.martialStatus,
      required this.group,
      required this.educationalStatus,
      required this.hasIncomeSource,
      required this.estimateMonthlyIncome,
      required this.maleChildren,
      required this.femaleChildren,
      required this.childrenInSchool,
      required this.totalFamilySize,
      required this.chronicIllnessHousehold,
      required this.mealsPerDay,
      required this.accessToHealthServices,
      required this.otherNotes,
      required this.individualGoal,
      this.status});

  factory SHGMemberModel.fromJson(Map<String, dynamic> json) {
    return SHGMemberModel(
      name: json['name'] ?? '',
      fullName: json['full_name'] ?? '',
      age: (json['age'] is int)
          ? json['age']
          : int.tryParse(json['age']?.toString() ?? '0') ?? 0,
      joiningDate:
          DateTime.tryParse(json['joining_date'] ?? '') ?? DateTime.now(),
      martialStatus: json['martial_status'] ?? '',
      group: json['group'] ?? '',
      educationalStatus: json['educational_status'] ?? '',
      hasIncomeSource: json['has_income_source'] ?? '',
      estimateMonthlyIncome: json['estimate_monthly_income'] ?? '',
      maleChildren: (json['male_children'] is int)
          ? json['male_children']
          : int.tryParse(json['male_children']?.toString() ?? '0') ?? 0,
      femaleChildren: (json['female_children'] is int)
          ? json['female_children']
          : int.tryParse(json['female_children']?.toString() ?? '0') ?? 0,
      childrenInSchool: (json['children_in_school'] is int)
          ? json['children_in_school']
          : int.tryParse(json['children_in_school']?.toString() ?? '0') ?? 0,
      totalFamilySize: (json['total_family_size'] is int)
          ? json['total_family_size']
          : int.tryParse(json['total_family_size']?.toString() ?? '0') ?? 0,
      chronicIllnessHousehold: json['chronic_illness_household'] ?? '',
      mealsPerDay: json['meals_per_day'] ?? '',
      accessToHealthServices: json['access_to_health_services'] ?? '',
      otherNotes: json['other_notes'] ?? '',
      individualGoal: json['individual_goal'] ?? '',
      status: json['status'] ?? "Active",
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'full_name': fullName,
      'age': age,
      'joining_date': joiningDate.toIso8601String(),
      'martial_status': martialStatus,
      'group': group,
      'educational_status': educationalStatus,
      'has_income_source': hasIncomeSource,
      'estimate_monthly_income': estimateMonthlyIncome,
      'male_children': maleChildren,
      'female_children': femaleChildren,
      'children_in_school': childrenInSchool,
      'total_family_size': totalFamilySize,
      'chronic_illness_household': chronicIllnessHousehold,
      'meals_per_day': mealsPerDay,
      'access_to_health_services': accessToHealthServices,
      'other_notes': otherNotes,
      'individual_goal': individualGoal,
      'status': status
    };
  }

  @override
  String get docName => name;
}
