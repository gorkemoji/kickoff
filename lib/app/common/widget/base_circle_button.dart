import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class BaseCircleButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color? bgColor;
  final IconData icon;
  final Color? iconColor;
  final double size;
  final bool isGlass;

  const BaseCircleButton({
    super.key,
    required this.onTap,
    this.bgColor = AppColors.darkGrey,
    required this.icon,
    this.size = 40,
    this.iconColor = AppColors.textPrimary,
    this.isGlass = true,
  });

  @override
  Widget build(BuildContext context) {
    final Widget buttonContent = InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: Center(
        child: Icon(
          icon,
          color: iconColor,
          size: size * 0.45,
        ),
      ),
    );

    if (isGlass) {
      return SizedBox(
        width: size,
        height: size,
        child: LiquidGlassLens(
          touch: const .flexing(LiquidGlassFlex()),
          style: LiquidGlassStyle(
            blur: 16,
            color: (bgColor ?? AppColors.darkGrey).withValues(alpha: 0.75),
            shape: .roundedRectangle(cornerRadius: size / 2),
          ),
          child: Material(
            color: Colors.transparent,
            shape: const CircleBorder(),
            child: buttonContent,
          ),
        ),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: buttonContent,
      ),
    );
  }
}