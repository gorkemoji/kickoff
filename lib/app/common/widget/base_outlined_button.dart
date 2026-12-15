import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/model/base_outlined_button_model.dart';
import 'package:material_ui/material_ui.dart';

class BaseOutlinedButton extends StatelessWidget {
  final BaseOutlinedButtonModel model;

  const BaseOutlinedButton({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: model.onTap,
      icon: model.icon != null ? Icon(model.icon, color: model.color) : const SizedBox.shrink(),
      label: Text(model.title, style: AppTypography.s14W400.copyWith(color: model.color)),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: model.color),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}