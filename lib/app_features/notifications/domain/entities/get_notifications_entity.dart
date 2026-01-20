class GetNotificationsResponseEntity {
  final bool? success;
  final String? message;
  final NotificationsDataEntity? data;

  const GetNotificationsResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class NotificationsDataEntity {
  final List<NotificationItemEntity>? notifications;
  final int? unreadCount;
  final PaginationEntity? pagination;

  const NotificationsDataEntity({
    this.notifications,
    this.unreadCount,
    this.pagination,
  });
}

class NotificationItemEntity {
  final String? id;
  final String? userId;
  final String? title;
  final String? body;
  final Map<String, dynamic>? metadata;
  final bool? read;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const NotificationItemEntity({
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
