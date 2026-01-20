import 'package:pharmacy/app_features/complaints/domain/entities/submit_complaints_entity.dart';

class SubmitComplaintResponseModel extends SubmitComplaintResponseEntity {
  const SubmitComplaintResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory SubmitComplaintResponseModel.fromJson(Map<String, dynamic> json) {
    return SubmitComplaintResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? ComplaintDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class ComplaintDataModel extends ComplaintDataEntity {
  const ComplaintDataModel({
    super.id,
    super.userId,
    super.orderId,
    super.subject,
    super.message,
    super.attachments,
    super.status,
    super.adminResponse,
    super.createdAt,
    super.updatedAt,
  });

  factory ComplaintDataModel.fromJson(Map<String, dynamic> json) {
    return ComplaintDataModel(
      id: json['_id'],
      userId: json['user'],
      orderId: json['order'],
      subject: json['subject'],
      message: json['message'],
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      status: json['status'],
      adminResponse: (json['adminResponse'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}
