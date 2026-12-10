import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

mixin MapMixin {
  String mapCodeToMessage(BuildContext context, String code) {
    return switch (code) {
      'fill_all_fields' => context.locale.fillAllFields,
      'passwords_dont_match' => context.locale.passwordsDontMatch,
      'registration_failed' => context.locale.registrationFailed,
      'email-already-in-use' => context.locale.emailInUse,
      'invalid-email' => context.locale.invalidEmail,
      'weak-password' => context.locale.weakPassword,
      'too-many-requests' => context.locale.tooManyRequests,
      'network-request-failed' => context.locale.networkError,
      'enter_email' => context.locale.enterEmail,
      'user-not-found' => context.locale.userNotFound,
      'login_failed' => context.locale.loginFailed,
      'wrong-password' => context.locale.wrongPassword,
      _ => context.locale.unexpectedError,
    };
  }
}