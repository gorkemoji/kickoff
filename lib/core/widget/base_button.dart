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

  const BaseButton({super.key, required this.onTap, required this.color,
    this.icon,
    this.iconColor,
    this.title,
    this.titleColor,
    this.borderColor,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: icon != null ? Icon(icon, color: iconColor) : const SizedBox.shrink(),
      label: title != null
          ? Text(title!, style: titleColor != null ? TextStyle(color: titleColor) : null)
          : const SizedBox.shrink(),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: titleColor ?? Colors.white,
        padding: const .symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: .circular(borderRadius)),
        side: borderColor != null ? BorderSide(color: borderColor!, width: 1) : null,
      ),
    );
  }
}