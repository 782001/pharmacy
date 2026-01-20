class MarkNotificationAsReadResponseEntity {
  final bool? success;
  final String? message;
  final MarkedNotificationDataEntity? data;

  const MarkNotificationAsReadResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class MarkedNotificationDataEntity {
  final String? id;
  final String? userId;
  final String? title;
  final String? body;
  final Map<String, dynamic>? metadata;
  final bool? read;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const MarkedNotificationDataEntity({
    this.id,
    this.userId,
    this.title,
    this.body,
    this.metadata,
    this.read,
    this.createdAt,
    this.updatedAt,
  });
}
