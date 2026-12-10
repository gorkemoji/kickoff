part of 'register_cubit.dart';

abstract class RegisterState extends Equatable {
  final bool isPasswordObscure;
  final bool isConfirmPasswordObscure;

  const RegisterState({
    this.isPasswordObscure = true,
    this.isConfirmPasswordObscure = true,
  });

  @override
  List<Object?> get props => [isPasswordObscure, isConfirmPasswordObscure];
}

class RegisterInitial extends RegisterState {
  const RegisterInitial({super.isPasswordObscure = true,
    super.isConfirmPasswordObscure = true,
  });
}

class RegisterLoading extends RegisterState {
  const RegisterLoading({required super.isPasswordObscure,
    required super.isConfirmPasswordObscure,
  });
}

class RegisterSuccess extends RegisterState {
  final User user;

  const RegisterSuccess({required this.user,
    required super.isPasswordObscure,
    required super.isConfirmPasswordObscure,
  });

  @override
  List<Object?> get props => [user, isPasswordObscure, isConfirmPasswordObscure];
}

class RegisterError extends RegisterState {
  final String errorCode;

  const RegisterError({
    required this.errorCode,
    required super.isPasswordObscure,
    required super.isConfirmPasswordObscure,
  });

  @override
  List<Object?> get props => [errorCode, isPasswordObscure, isConfirmPasswordObscure];
}

class RegisterFormUpdated extends RegisterState {
  const RegisterFormUpdated({
    required super.isPasswordObscure,
    required super.isConfirmPasswordObscure,
  });
}