import 'package:pharmacy/app_features/notifications/domain/entities/get_notifications_entity.dart';

class GetNotificationsResponseModel extends GetNotificationsResponseEntity {
  const GetNotificationsResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetNotificationsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetNotificationsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? NotificationsDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class NotificationsDataModel extends NotificationsDataEntity {
  const NotificationsDataModel({
    super.notifications,
    super.unreadCount,
    super.pagination,
  });

  factory NotificationsDataModel.fromJson(Map<String, dynamic> json) {
    return NotificationsDataModel(
      notifications: (json['notifications'] as List<dynamic>?)
          ?.map((e) => NotificationItemModel.fromJson(e))
          .toList(),
      unreadCount: json['unreadCount'],
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'])
          : null,
    );
  }
}

class NotificationItemModel extends NotificationItemEntity {
  const NotificationItemModel({
    super.id,
    super.userId,
    super.title,
    super.body,
    super.metadata,
    super.read,
    super.createdAt,
    super.updatedAt,
  });

  factory NotificationItemModel.fromJson(Map<String, dynamic> json) {
    return NotificationItemModel(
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
