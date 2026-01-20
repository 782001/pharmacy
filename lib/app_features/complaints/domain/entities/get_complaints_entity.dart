class GetComplaintsResponseEntity {
  final bool? success;
  final String? message;
  final ComplaintsDataEntity? data;

  const GetComplaintsResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class ComplaintsDataEntity {
  final List<ComplaintItemEntity>? complaints;
  final PaginationEntity? pagination;

  const ComplaintsDataEntity({
    this.complaints,
    this.pagination,
  });
}

class ComplaintItemEntity {
  final String? id;
  final String? userId;
  final ComplaintOrderEntity? order;
  final String? subject;
  final String? message;
  final List<String>? attachments;
  final String? status;
  final List<String>? adminResponse;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ComplaintItemEntity({
    this.id,
    this.userId,
    this.order,
    this.subject,
    this.message,
    this.attachments,
    this.status,
    this.adminResponse,
    this.createdAt,
    this.updatedAt,
  });
}

class ComplaintOrderEntity {
  final String? id;
  final String? orderNo;

  const ComplaintOrderEntity({
    this.id,
    this.orderNo,
  });
}

class PaginationEntity {
  final int? page;
  final int? limit;
  final int? total;
  final int? pages;

  const PaginationEntity({
    this.page,
    this.limit,
    this.total,
    this.pages,
  });
}
