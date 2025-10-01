import 'package:ecd/common/abstact_base/base_model.dart';

class CenterDetailModel extends BaseModel {
  final String name;
  final String centerName;
  final String? status;
  final String? localPartner;

  final String? region;
  final String? zone;
  final String? woreda;
  final String? kebele;
  final String? locationDescription;

  final String? facilitatorName;
  final DateTime? startDate;

  List<Map<String, dynamic>>? images;

  CenterDetailModel({
    required this.name,
    required this.centerName,
    this.status,
    this.localPartner,
    this.region,
    this.zone,
    this.woreda,
    this.kebele,
    this.locationDescription,
    this.facilitatorName,
    this.startDate,
    this.images,
  });

  factory CenterDetailModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return CenterDetailModel(
      name: json['name'],
      centerName: json['center_name'] ?? '',
      status: json['status'],
      localPartner: json['local_partner'],
      region: json['region'],
      zone: json['zone'],
      woreda: json['woreda'],
      kebele: json['kebele'],
      locationDescription: json['location_description'],
      facilitatorName: json['facilitator_name'],
      startDate: json['start_date'] != null
          ? DateTime.tryParse(json['start_date'])
          : null,
      images: json['center_photo'] != null
          ? List<Map<String, dynamic>>.from(json['center_photo'])
          : <Map<String, dynamic>>[],
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'name': name,
        'center_name': centerName,
        'status': status,
        'local_partner': localPartner,
        'region': region,
        'zone': zone,
        'woreda': woreda,
        'kebele': kebele,
        'location_description': locationDescription,
        'facilitator_name': facilitatorName,
        'start_date': startDate?.toString(),
        'center_photo': images,
      };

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
