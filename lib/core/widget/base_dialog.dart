import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/model/base_button_model.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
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
      shape: RoundedRectangleBorder(borderRadius: AppBorderRadius.medium.radius),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: AppSizes.displayMedium.value),
          AppSpacing.md.vertical,
          Text(title, textAlign: TextAlign.center, style: AppTypography.s24W800.copyWith(color: titleColor)),
          if (description != null) ...[
            AppSpacing.md.vertical,
            Text(description!, style: AppTypography.s14W400, textAlign: TextAlign.center),
          ],
          AppSpacing.md.vertical,
          BaseButton(
            model: BaseButtonModel(
              color: buttonColor,
              onTap: onButtonTap,
              icon: Icons.refresh_rounded,
              iconColor: Colors.white,
              title: buttonTitle,
            ),
          ),
        ],
      ).paddingAll(20),
    );
  }
}
