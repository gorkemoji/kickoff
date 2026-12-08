import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/core/service/notification_service.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationService _notificationService;
  StreamSubscription? _notificationsSubscription;

  NotificationCubit(this._notificationService) : super(const NotificationInitial()) { _init(); }

  Future<void> _init() async {
    final granted = await _notificationService.isPermissionGranted();

    _notificationsSubscription = _notificationService.getUserNotificationsStream().listen((notifications) {
      emit(NotificationLoaded(isPermissionGranted: granted, notifications: notifications));
    });
  }

  @override
  Future<void> close() {
    _notificationsSubscription?.cancel();
    return super.close();
  }
}