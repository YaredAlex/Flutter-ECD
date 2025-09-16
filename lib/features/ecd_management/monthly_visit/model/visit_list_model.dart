import 'package:ecd/common/abstact_base/base_model.dart';
import 'package:uuid/uuid.dart';

class VisitModel {
  final String centerName; // Link
  final DateTime? visitDate; // Date
  final String recordedBy; // Link
  final String coordinatorName; // Link
  final String gpsLocationOfVisit; // Geolocation (can also be LatLng if parsed)
  final String template; // Link
  final List<QuestionModel> questions; // Table
  final List<PhotoModel> photos; // Table
  final String overallStatus; // Select
  final double score; // Percent
  final String name; // Document ID

  VisitModel({
    required this.centerName,
    this.visitDate,
    required this.recordedBy,
    required this.coordinatorName,
    required this.gpsLocationOfVisit,
    required this.template,
    required this.questions,
    required this.photos,
    required this.overallStatus,
    required this.score,
    required this.name,
  });

  factory VisitModel.fromJson(Map<String, dynamic> json) {
    return VisitModel(
      name: json['name'],
      centerName: json['center_name'] ?? '',
      visitDate: json['visit_date'] != null
          ? DateTime.tryParse(json['visit_date'])
          : null,
      recordedBy: json['recorded_by'] ?? '',
      coordinatorName: json['coordinator_name'] ?? '',
      gpsLocationOfVisit: json['gps_location_of_visit'] ?? '',
      template: json['template'] ?? '',
      questions: (json['questions'] as List<dynamic>?)
              ?.map((e) => QuestionModel.fromJson(e))
              .toList() ??
          [],
      photos: (json['attach_image'] as List<dynamic>?)
              ?.map((e) => PhotoModel.fromJson(e))
              .toList() ??
          [],
      overallStatus: json['overall_status'] ?? '',
      score: (json['score'] is num)
          ? (json['score'] as num).toDouble()
          : double.tryParse(json['score']?.toString() ?? '0') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'center_name': centerName,
      'visit_date': visitDate?.toIso8601String(),
      'recorded_by': recordedBy,
      'coordinator_name': coordinatorName,
      'gps_location_of_visit': gpsLocationOfVisit,
      'template': template,
      'questions': questions.map((e) => e.toJson()).toList(),
      'attach_image': photos.map((e) => e.toJson()).toList(),
      'overall_status': overallStatus,
      'score': score,
    };
  }
}

class QuestionModel extends BaseModel {
  final String question;
  final String response;
  final String category;
  final String? remarks;
  final String? recommendedAction;
  final String? id;

  QuestionModel({
    required this.question,
    required this.response,
    required this.category,
    this.remarks,
    this.recommendedAction,
    this.id,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['name'] ?? Uuid().v4(),
      question: json['question'] ?? '',
      response: json['response'] ?? '',
      category: json['category'] ?? '',
      remarks: json['remarks'],
      recommendedAction: json['recommended_action'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'response': response,
      'category': category,
      'remarks': remarks,
      'recommended_action': recommendedAction,
    };
  }

  @override
  fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      question: json['question'] ?? '',
      response: json['response'] ?? '',
      category: json['category'] ?? '',
      remarks: json['remarks'],
      recommendedAction: json['recommended_action'],
    );
  }

  QuestionModel copyWith(Map<String, dynamic> val) {
    return QuestionModel(
      id: id,
      question: question,
      response: val['response'] ?? response,
      category: category,
      remarks: val['remarks'] ?? remarks,
      recommendedAction: val['recommended_action'] ?? recommendedAction,
    );
  }
}

class PhotoModel {
  final String fileUrl;

  PhotoModel({required this.fileUrl});

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      fileUrl: json['file_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'file_url': fileUrl,
    };
  }
}
