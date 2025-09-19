class ParentingFacilitatorModel {
  final String name;
  final String fullName;
  final String? mobileNo;
  final String? email;
  final String? bio;
  final String? enabled;
  final String? assignedCenter;
  final DateTime? creation;

  ParentingFacilitatorModel(
      {required this.name,
      required this.fullName,
      this.creation,
      this.mobileNo,
      this.email,
      this.bio,
      this.enabled,
      this.assignedCenter});

  factory ParentingFacilitatorModel.fromJson(Map<String, dynamic> json) {
    return ParentingFacilitatorModel(
      name: json['name'] ?? '',
      creation:
          json['creation'] != null ? DateTime.tryParse(json['creation']) : null,
      fullName: json['full_name'] ?? '',
      mobileNo: json['mobile_no'],
      email: json['email'],
      bio: json['bio'],
      enabled: json['enabled'],
      assignedCenter: json['assigned_ecd_center'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'full_name': fullName,
      'creation': creation,
      'mobile_no': mobileNo,
      'email': email,
      'bio': bio,
      'enabled': enabled,
      'assigned_ecd_center': assignedCenter,
    };
  }

  bool get isActive => enabled?.toLowerCase() == "yes";
}
