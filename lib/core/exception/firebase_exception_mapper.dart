import 'package:firebase_auth/firebase_auth.dart';
import 'package:kickoff/core/exception/app_exception.dart';

class FirebaseExceptionMapper {
  static AppException map(dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return const AppException('No account found with this email address.', code: 'user-not-found');
        case 'wrong-password':
        case 'invalid-credential':
          return const AppException('Incorrect email or password. Please try again.', code: 'wrong-password');
        case 'email-already-in-use':
          return const AppException('An account already exists with this email address.', code: 'email-already-in-use');
        case 'invalid-email':
          return const AppException('Please enter a valid email address.', code: 'invalid-email');
        case 'weak-password':
          return const AppException('Password should be at least 6 characters long.', code: 'weak-password');
        case 'user-disabled':
          return const AppException('This user account has been disabled.', code: 'user-disabled');
        case 'too-many-requests':
          return const AppException('Too many unsuccessful attempts. Please try again later.', code: 'too-many-requests');
        case 'network-request-failed':
          return const AppException('Network error. Please check your internet connection.', code: 'network-request-failed');
        case 'requires-recent-login':
          return const AppException('Account deletion requires you to re-login for security reasons. Please login again.',
            code: 'requires-recent-login',
          );
        default:
          return AppException(error.message ?? 'An authentication error occurred.', code: error.code);
      }
    } else if (error is FirebaseException) {
      switch (error.code) {
        case 'permission-denied':
          return const AppException('Access denied. You do not have permission.', code: 'permission-denied');
        case 'not-found':
          return const AppException('Requested resource was not found.', code: 'not-found');
        case 'already-exists':
          return const AppException('The resource already exists.', code: 'already-exists');
        case 'quota-exceeded':
          return const AppException('Server limit exceeded. Please try again later.', code: 'quota-exceeded');
        case 'unauthenticated':
          return const AppException('User is unauthenticated. Please log in again.', code: 'unauthenticated');
        default:
          return AppException(error.message ?? 'A database error occurred.', code: error.code);
      }
    } else if (error is AppException) { return error; }

    return AppException(error.toString());
  }
}