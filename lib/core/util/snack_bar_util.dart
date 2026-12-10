import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class SnackBarUtil {
  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(
      SnackBar(content: Text(message, style: AppTypography.s14W400),
        backgroundColor: AppColors.darkGrey,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  static void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(
      SnackBar(content: Text(message, style: AppTypography.s14W400),
        backgroundColor: AppColors.darkGrey,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  static void showInfo(BuildContext context, String message) {
    ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(
      SnackBar(content: Text(message, style: AppTypography.s14W400),
        backgroundColor: AppColors.darkGrey,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}