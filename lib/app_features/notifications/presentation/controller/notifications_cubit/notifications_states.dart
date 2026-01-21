abstract class NotificationsState {}

class NotificationsInitialState extends NotificationsState {}

class GetNotificationsLoadingState extends NotificationsState {}

class GetNotificationsErrorState extends NotificationsState {


  GetNotificationsErrorState();
}

class GetNotificationsSucssesState extends NotificationsState {
  final String message;

  GetNotificationsSucssesState({
    required this.message,
  });
}

class MarkNotificationAsReadLoadingState extends NotificationsState {}

class MarkNotificationAsReadErrorState extends NotificationsState {


  MarkNotificationAsReadErrorState();
}

class MarkNotificationAsReadSucssesState extends NotificationsState {
  final String message;

  MarkNotificationAsReadSucssesState({
    required this.message,
  });
}
