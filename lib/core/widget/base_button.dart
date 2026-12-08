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
  final Color? shadowColor;
  final double? elevation;
  final bool enableGlow;
  final bool isLoading;

  const BaseButton({super.key, required this.onTap, required this.color,
    this.icon,
    this.iconColor,
    this.title,
    this.titleColor,
    this.borderColor,
    this.borderRadius = 8,
    this.shadowColor,
    this.elevation,
    this.enableGlow = false,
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
        shadowColor: shadowColor,
        elevation: elevation ?? (shadowColor != null && !enableGlow ? 6 : 0),
      ),
      child: buttonContent,
    );

    if (enableGlow || shadowColor != null) {
      final glowColor = shadowColor ?? color;

      buttonWidget = Container(
        decoration: BoxDecoration(borderRadius: .circular(borderRadius),
          boxShadow: [
            BoxShadow(color: glowColor.withValues(alpha: isLoading ? 0.15 : 0.35),
              blurRadius: 1, spreadRadius: 1, offset: const Offset(0, 0),
            ),
          ],
        ),
        child: buttonWidget,
      );
    }

    return buttonWidget;
  }
}