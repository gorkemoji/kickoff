import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class LiquidGlassCapsuleActionsWidget extends StatelessWidget {
  final VoidCallback onTap1;
  final IconData icon1;
  final Color iconColor1;

  final VoidCallback onTap2;
  final IconData icon2;
  final Color iconColor2;

  const LiquidGlassCapsuleActionsWidget({
    super.key,
    required this.onTap1,
    required this.icon1,
    this.iconColor1 = AppColors.accent,
    required this.onTap2,
    required this.icon2,
    this.iconColor2 = AppColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: LiquidGlassLens(
        touch: const .flexing(LiquidGlassFlex()),
        style: LiquidGlassStyle(
          blur: 16,
          color: AppColors.darkGrey.withValues(alpha: 0.75),
          shape: const .roundedRectangle(cornerRadius: 20),
        ),
        child: Material(
          color: Colors.transparent,
          child: Row(
            mainAxisSize: .min,
            children: [
              InkWell(
                borderRadius: const BorderRadius.only(
                  topLeft: .circular(20),
                  bottomLeft: .circular(20),
                ),
                onTap: onTap1,
                child: Icon(icon1, color: iconColor1, size: 18).paddingSymmetric(horizontal: 14, vertical: 10)
              ),
              Container(width: 1, height: 16, color: Colors.white12),
              InkWell(
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                onTap: onTap2,
                child: Icon(icon2, color: iconColor2, size: 18).paddingSymmetric(horizontal: 14, vertical: 10)
              ),
            ],
          ),
        ),
      ),
    );
  }
}