import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BaseCircleButtonModel {
  final VoidCallback onTap;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final double size;
  final bool isGlass;

  const BaseCircleButtonModel({
    required this.onTap,
    required this.icon,
    this.bgColor = AppColors.darkGrey,
    this.iconColor = AppColors.textPrimary,
    this.size = 40,
    this.isGlass = true,
  });
}
