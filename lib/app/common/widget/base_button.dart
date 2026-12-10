import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BaseButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color color;
  final IconData? icon;
  final Color? iconColor;
  final String? title;
  final Color? titleColor;
  final Color? borderColor;
  final double borderRadius;
  final double? elevation;
  final bool isLoading;

  const BaseButton({super.key, required this.onTap,
    this.color = AppColors.accent,
    this.icon,
    this.iconColor,
    this.title,
    this.titleColor = Colors.black,
    this.borderColor,
    this.borderRadius = 24,
    this.elevation,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget buttonContent;

    if (isLoading) {
      buttonContent = SizedBox(width: 20, height: 20,
        child: CircularProgressIndicator(strokeWidth: 2.5, color: titleColor ?? Colors.black),
      );
    } else {
      buttonContent = Row(mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, color: iconColor),
            const SizedBox(width: 6),
          ],
          if (title != null)
            Flexible(
              child: Text(
                title!,
                style: titleColor != null ? TextStyle(color: titleColor) : null,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
        ],
      );
    }

    Widget buttonWidget = ElevatedButton(
      onPressed: isLoading ? null : onTap,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(64, 48),
        backgroundColor: isLoading ? color.withValues(alpha: 0.6) : color,
        disabledBackgroundColor: color.withValues(alpha: 0.6),
        foregroundColor: titleColor ?? Colors.white,
        padding: const .symmetric(horizontal: 12, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: .circular(borderRadius)),
        side: borderColor != null ? BorderSide(color: borderColor!, width: 1) : null,
      ),
      child: buttonContent,
    );
    return buttonWidget;
  }
}