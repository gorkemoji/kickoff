part of 'login_cubit.dart';

abstract class LoginState extends Equatable {
  final bool isPasswordObscure;

  const LoginState({this.isPasswordObscure = true});

  @override
  List<Object?> get props => [isPasswordObscure];
}

class LoginInitial extends LoginState { const LoginInitial({super.isPasswordObscure = true}); }
class LoginLoading extends LoginState { const LoginLoading({required super.isPasswordObscure}); }

class LoginSuccess extends LoginState {
  final User user;

  const LoginSuccess({required this.user, required super.isPasswordObscure});

  @override
  List<Object?> get props => [user, isPasswordObscure];
}

class LoginError extends LoginState {
  final String errorCode;

  const LoginError({required this.errorCode, required super.isPasswordObscure});

  @override
  List<Object?> get props => [errorCode, isPasswordObscure];
}

class LoginFormUpdated extends LoginState { const LoginFormUpdated({required super.isPasswordObscure}); }