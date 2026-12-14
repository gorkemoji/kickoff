import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BaseCircleButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color? bgColor;
  final IconData icon;
  final Color? iconColor;
  final double size;

  const BaseCircleButton({super.key, required this.onTap,
    this.bgColor = AppColors.darkGrey,
    required this.icon, this.size = 40,
    this.iconColor = AppColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: bgColor, shape: .circle),
      child: IconButton(
        padding: .zero,
        icon: Icon(
          icon,
          color: iconColor,
          size: 18
        ),
        onPressed: onTap),
    );
  }
}