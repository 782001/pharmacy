import 'package:pharmacy/app_features/complaints/domain/entities/get_complaints_entity.dart';

class GetComplaintsResponseModel extends GetComplaintsResponseEntity {
  const GetComplaintsResponseModel({super.success, super.message, super.data});

  factory GetComplaintsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetComplaintsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? ComplaintsDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class ComplaintsDataModel extends ComplaintsDataEntity {
  const ComplaintsDataModel({super.complaints, super.pagination});

  factory ComplaintsDataModel.fromJson(Map<String, dynamic> json) {
    return ComplaintsDataModel(
      complaints: (json['complaints'] as List<dynamic>?)
          ?.map((e) => ComplaintItemModel.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'])
          : null,
    );
  }
}

class ComplaintItemModel extends ComplaintItemEntity {
  const ComplaintItemModel({
    super.id,
    super.userId,
    super.order,
    super.subject,
    super.message,
    super.attachments,
    super.status,
    super.adminResponse,
    super.createdAt,
    super.updatedAt,
  });

  factory ComplaintItemModel.fromJson(Map<String, dynamic> json) {
    return ComplaintItemModel(
      id: json['_id'],
      userId: json['user'],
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

class ComplaintOrderModel extends ComplaintOrderEntity {
  const ComplaintOrderModel({super.id, super.orderNo});

  factory ComplaintOrderModel.fromJson(Map<String, dynamic> json) {
    return ComplaintOrderModel(id: json['_id'], orderNo: json['orderNo']);
  }
}

class PaginationModel extends PaginationEntity {
  const PaginationModel({super.page, super.limit, super.total, super.pages});

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
      pages: json['pages'],
    );
  }
}
