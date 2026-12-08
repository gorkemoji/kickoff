part of 'notification_cubit.dart';

abstract class NotificationState extends Equatable {
  const NotificationState();

  @override
  List<Object?> get props => [];
}

class NotificationInitial extends NotificationState { const NotificationInitial(); }

class NotificationLoaded extends NotificationState {
  final bool isPermissionGranted;
  final List<Map<String, dynamic>> notifications;

  const NotificationLoaded({
    required this.isPermissionGranted,
    this.notifications = const [],
  });

  @override
  List<Object?> get props => [isPermissionGranted, notifications];
}