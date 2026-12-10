import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:material_ui/material_ui.dart';

class BaseDialog extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color? bgColor;
  final String title;
  final Color titleColor;
  final String? description;
  final String buttonTitle;
  final Color buttonColor;
  final VoidCallback onButtonTap;

  const BaseDialog({
    super.key,
    required this.icon,
    required this.iconColor,
    this.bgColor = Colors.black,
    required this.title,
    required this.titleColor,
    this.description,
    required this.buttonTitle,
    required this.buttonColor,
    required this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(borderRadius: .circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 60),
          const SizedBox(height: 16),
          Text(title, textAlign: TextAlign.center, style: AppTypography.s24W800.copyWith(color: titleColor)),
          if (description != null) ...[
            const SizedBox(height: 12),
            Text(description!, style: AppTypography.s14W400, textAlign: TextAlign.center),
          ],
          const SizedBox(height: 16),
          BaseButton(color: buttonColor, onTap: onButtonTap, icon: Icons.refresh_rounded,
            iconColor: Colors.white,
            title: buttonTitle,
          ),
        ],
      ).paddingAll(20),
    );
  }
}