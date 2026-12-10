import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/widget/base_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class DialogUtil {
  static Future<void> showDeleteAccountDialog(BuildContext context, {required VoidCallback onConfirm}) async {
    showDialog(context: context,
      builder: (dialogContext) => BaseDialog(icon: PhosphorIcons.trashBold, iconColor: Colors.red,
        bgColor: AppColors.darkGrey, title: 'Delete Account', titleColor: Colors.red,
        description: 'Are you sure you want to permanently delete your account and all data? This action cannot be undone.',
        buttonTitle: 'Delete Account', buttonColor: Colors.red,
        onButtonTap: () {
          Navigator.pop(dialogContext);
          onConfirm();
        },
      ),
    );
  }

  static Future<void> showConfirmDialog(BuildContext context, {required String title,
    required String description, required String confirmButtonTitle, required Color confirmButtonColor,
    required IconData icon, required Color iconColor, required VoidCallback onConfirm,
  }) async {
    showDialog(context: context,
      builder: (dialogContext) => BaseDialog(icon: icon, iconColor: iconColor,
        bgColor: AppColors.darkGrey, title: title, titleColor: Colors.white, description: description,
        buttonTitle: confirmButtonTitle, buttonColor: confirmButtonColor,
        onButtonTap: () {
          Navigator.pop(dialogContext);
          onConfirm();
        },
      ),
    );
  }
}