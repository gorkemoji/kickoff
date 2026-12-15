import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BaseOutlinedButtonModel {
  final VoidCallback onTap;
  final String title;
  final IconData? icon;
  final Color color;

  const BaseOutlinedButtonModel({
    required this.onTap,
    required this.title,
    this.icon,
    this.color = AppColors.accent,
  });
}