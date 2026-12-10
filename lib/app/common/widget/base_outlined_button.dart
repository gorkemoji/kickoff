import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class BaseOutlinedButton extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final IconData? icon;
  final Color color;

  const BaseOutlinedButton({super.key, required this.onTap, required this.title, this.icon, this.color = AppColors.accent});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(onPressed: onTap,
      icon: icon != null ? Icon(icon, color: color) : const SizedBox.shrink(),
      label: Text(title, style: AppTypography.s14W400.copyWith(color: color)),
      style: OutlinedButton.styleFrom(side: BorderSide(color: color),
        padding: const .symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: .circular(8)),
      ),
    );
  }
}