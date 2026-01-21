import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/notifications/domain/entities/get_notifications_entity.dart';
import 'package:pharmacy/app_features/notifications/domain/entities/mark_notification_as_read_entity.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';
import 'package:pharmacy/app_features/notifications/presentation/controller/notifications_cubit/notifications_states.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final GetNotificationsUseCase kGetNotificationsUseCase;
  final MarkNotificationAsReadUseCase kMarkNotificationAsReadUseCase;

  NotificationsCubit({
    required this.kGetNotificationsUseCase,
    required this.kMarkNotificationAsReadUseCase,
  }) : super(NotificationsInitialState());

  static NotificationsCubit get(context) =>
      BlocProvider.of<NotificationsCubit>(context);
  GetNotificationsResponseEntity? getNotificationsResponseEntity;
  void getNotificationsMithode() async {
    emit(GetNotificationsLoadingState());

    final response = await kGetNotificationsUseCase(
      GetNotificationsParameters(),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetNotificationsErrorState');
        emit(GetNotificationsErrorState());
      },
      (r) {
        getNotificationsResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetNotificationsSucssesState(message: r.message!));
      },
    );
  }

  MarkNotificationAsReadResponseEntity? markNotificationAsReadResponseEntity;
  void markNotificationAsReadMithode({required String notificationId}) async {
    emit(MarkNotificationAsReadLoadingState());

    final response = await kMarkNotificationAsReadUseCase(
      MarkNotificationAsReadParameters(notificationId: notificationId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: MarkNotificationAsReadErrorState');
        emit(MarkNotificationAsReadErrorState());
      },
      (r) {
        markNotificationAsReadResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(MarkNotificationAsReadSucssesState(message: r.message!));
      },
    );
  }
}
