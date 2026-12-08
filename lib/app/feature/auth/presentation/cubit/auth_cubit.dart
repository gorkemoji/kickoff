import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/core/exception/firebase_exception_mapper.dart';
import 'package:kickoff/core/service/auth_service.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;
  StreamSubscription<User?>? _authSubscription;

  AuthCubit(this._authService) : super(const AuthInitial()) { _initAuthListener(); }

  void _initAuthListener() {
    _authSubscription = _authService.authStateChanges.listen((user) {
      if (user != null) { emit(Authenticated(user)); }
      else { emit(const Unauthenticated()); }
    });
  }

  Future<void> login({required String email, required String password}) async {
    emit(const AuthLoading());
    try {
      final credential = await _authService.signInWithEmailAndPassword(email: email.trim(), password: password.trim());
      if (credential?.user != null) { emit(Authenticated(credential!.user!)); }
      else {
        final user = _authService.currentUser;
        if (user != null) { emit(Authenticated(user)); }
        else { emit(const Unauthenticated()); }
      }
    } catch (e) {
      final appException = FirebaseExceptionMapper.map(e);
      emit(AuthError(appException.message));
    }
  }

  Future<void> register({required String email, required String password}) async {
    emit(const AuthLoading());
    try {
      final credential = await _authService.createUserWithEmailAndPassword(email: email.trim(), password: password.trim());
      if (credential?.user != null) { emit(Authenticated(credential!.user!)); }
      else {
        final user = _authService.currentUser;
        if (user != null) { emit(Authenticated(user)); }
        else { emit(const Unauthenticated()); }
      }
    } catch (e) {
      final appException = FirebaseExceptionMapper.map(e);
      emit(AuthError(appException.message));
    }
  }

  Future<void> sendPasswordReset({required String email}) async {
    emit(const AuthLoading());
    try {
      await _authService.sendPasswordResetEmail(email: email.trim());
      emit(const AuthSuccess(message: 'If an account exists for this email, a reset link has been sent.'));
    } catch (e) {
      final appException = FirebaseExceptionMapper.map(e);
      emit(AuthError(appException.message));
    }
  }

  Future<void> deleteAccount() async {
    emit(const AuthLoading());
    try {
      await _authService.deleteAccount();
      emit(const Unauthenticated());
    } catch (e) {
      final appException = FirebaseExceptionMapper.map(e);
      emit(AuthError(appException.message));
    }
  }

  Future<void> logout() async {
    try {
      await _authService.signOut();
      emit(const Unauthenticated());
    } catch (e) {
      final appException = FirebaseExceptionMapper.map(e);
      emit(AuthError(appException.message));
    }
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}