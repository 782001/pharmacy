import 'package:pharmacy/app_features/notifications/domain/entities/mark_notification_as_read_entity.dart';

class MarkNotificationAsReadResponseModel
    extends MarkNotificationAsReadResponseEntity {
  const MarkNotificationAsReadResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory MarkNotificationAsReadResponseModel.fromJson(
      Map<String, dynamic> json) {
    return MarkNotificationAsReadResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? MarkedNotificationDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class MarkedNotificationDataModel extends MarkedNotificationDataEntity {
  const MarkedNotificationDataModel({
    super.id,
    super.userId,
    super.title,
    super.body,
    super.metadata,
    super.read,
    super.createdAt,
    super.updatedAt,
  });

  factory MarkedNotificationDataModel.fromJson(Map<String, dynamic> json) {
    return MarkedNotificationDataModel(
      id: json['_id'],
      userId: json['user'],
      title: json['title'],
      body: json['body'],
      metadata: json['metadata'] != null
          ? Map<String, dynamic>.from(json['metadata'])
          : null,
      read: json['read'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}
