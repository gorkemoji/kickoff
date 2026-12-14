import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class SettingsTileWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? titleColor;

  const SettingsTileWidget({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.iconColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .only(bottom: AppSpacing.sm.value),
      child: InkWell(
        borderRadius: AppBorderRadius.extraLarge.radius,
        onTap: onTap,
        child: Container(
          padding: .all(AppSpacing.lg.value),
          decoration: BoxDecoration(
            color: AppColors.darkGrey,
            borderRadius: AppBorderRadius.extraLarge.radius,
          ),
          child: Row(
            children: [
              Container(
                padding: .all(AppSpacing.xs.value),
                decoration: BoxDecoration(
                  color: (iconColor ?? AppColors.accent).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor ?? AppColors.accent, size: 20),
              ),
              AppSpacing.md.horizontal,
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.s16W600.copyWith(color: titleColor ?? Colors.white),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: AppTypography.s12W400,
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null)
                trailing!
              else if (onTap != null)
                const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}