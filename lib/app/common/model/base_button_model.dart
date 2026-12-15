import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BaseButtonModel {
  final VoidCallback onTap;
  final Color color;
  final IconData? icon;
  final Color? iconColor;
  final String? title;
  final Color titleColor;
  final Color? borderColor;
  final double borderRadius;
  final double? elevation;
  final bool isLoading;

  const BaseButtonModel({
    required this.onTap,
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
}
