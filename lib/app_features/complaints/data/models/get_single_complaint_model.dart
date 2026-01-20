import 'package:pharmacy/app_features/complaints/domain/entities/get_single_complaint_entity.dart';

class GetSingleComplaintResponseModel extends GetSingleComplaintResponseEntity {
  const GetSingleComplaintResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetSingleComplaintResponseModel.fromJson(Map<String, dynamic> json) {
    return GetSingleComplaintResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? SingleComplaintDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class SingleComplaintDataModel extends SingleComplaintDataEntity {
  const SingleComplaintDataModel({
    super.id,
    super.user,
    super.order,
    super.subject,
    super.message,
    super.attachments,
    super.status,
    super.adminResponse,
    super.createdAt,
    super.updatedAt,
  });

  factory SingleComplaintDataModel.fromJson(Map<String, dynamic> json) {
    return SingleComplaintDataModel(
      id: json['_id'],
      user: json['user'] != null
          ? ComplaintUserModel.fromJson(json['user'])
          : null,
      order: json['order'] != null
          ? ComplaintOrderModel.fromJson(json['order'])
          : null,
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

class ComplaintUserModel extends ComplaintUserEntity {
  const ComplaintUserModel({super.id, super.fullname, super.email});

  factory ComplaintUserModel.fromJson(Map<String, dynamic> json) {
    return ComplaintUserModel(
      id: json['_id'],
      fullname: json['fullname'],
      email: json['email'],
    );
  }
}

class ComplaintOrderModel extends ComplaintOrderEntity {
  const ComplaintOrderModel({super.id, super.orderNo});

  factory ComplaintOrderModel.fromJson(Map<String, dynamic> json) {
    return ComplaintOrderModel(id: json['_id'], orderNo: json['orderNo']);
  }
}
