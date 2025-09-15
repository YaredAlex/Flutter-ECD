class ParentingGroupModel {
  final String name;
  final String groupName;
  final String? status;
  final String? facilitator;
  final String? ecdCenter;
  final DateTime? meetingDayTime;
  final String? description;

  // Location info
  final String? region;
  final String? zone;
  final String? woreda;
  final String? kebele;

  // Table MultiSelect
  final String? localPartners;

  ParentingGroupModel({
    required this.name,
    required this.groupName,
    this.status,
    this.facilitator,
    this.ecdCenter,
    this.meetingDayTime,
    this.description,
    this.region,
    this.zone,
    this.woreda,
    this.kebele,
    this.localPartners,
  });

  factory ParentingGroupModel.fromJson(Map<String, dynamic> json) {
    return ParentingGroupModel(
      name: json['name'] ?? '',
      groupName: json['group_name'] ?? '',
      status: json['status'],
      facilitator: json['facilitator'],
      ecdCenter: json['ecd_center'],
      meetingDayTime: json['meeting_day_time'] != null
          ? DateTime.tryParse(json['meeting_day_time'])
          : null,
      description: json['description'],
      region: json['region'],
      zone: json['zone'],
      woreda: json['woreda'],
      kebele: json['kebele'],
      localPartners: json['local_partner'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'group_name': groupName,
      'status': status,
      'facilitator': facilitator,
      'ecd_center': ecdCenter,
      'meeting_day_time': meetingDayTime?.toIso8601String(),
      'description': description,
      'region': region,
      'zone': zone,
      'woreda': woreda,
      'kebele': kebele,
      'local_partner': localPartners,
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
}
