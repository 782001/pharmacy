class GetSingleComplaintResponseEntity {
  final bool? success;
  final String? message;
  final SingleComplaintDataEntity? data;

  const GetSingleComplaintResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class SingleComplaintDataEntity {
  final String? id;
  final ComplaintUserEntity? user;
  final ComplaintOrderEntity? order;
  final String? subject;
  final String? message;
  final List<String>? attachments;
  final String? status;
  final List<String>? adminResponse;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const SingleComplaintDataEntity({
    this.id,
    this.user,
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

class ComplaintUserEntity {
  final String? id;
  final String? fullname;
  final String? email;

  const ComplaintUserEntity({
    this.id,
    this.fullname,
    this.email,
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
