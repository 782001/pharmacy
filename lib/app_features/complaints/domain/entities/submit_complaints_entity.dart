class SubmitComplaintResponseEntity {
  final bool? success;
  final String? message;
  final ComplaintDataEntity? data;

  const SubmitComplaintResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class ComplaintDataEntity {
  final String? id;
  final String? userId;
  final String? orderId;
  final String? subject;
  final String? message;
  final List<String>? attachments;
  final String? status;
  final List<String>? adminResponse;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ComplaintDataEntity({
    this.id,
    this.userId,
    this.orderId,
    this.subject,
    this.message,
    this.attachments,
    this.status,
    this.adminResponse,
    this.createdAt,
    this.updatedAt,
  });
}
