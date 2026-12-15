import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class BaseCircleButton extends StatelessWidget {
  final BaseCircleButtonModel model;

  const BaseCircleButton({
    super.key,
    required this.model
  });

  @override
  Widget build(BuildContext context) {
    final Widget buttonContent = InkWell(
      customBorder: const CircleBorder(),
      onTap: model.onTap,
      child: Center(
        child: Icon(
          model.icon,
          color: model.iconColor,
          size: model.size * 0.45,
        ),
      ),
    );

    if (model.isGlass) {
      return SizedBox(
        width: model.size,
        height: model.size,
        child: LiquidGlassLens(
          touch: const .flexing(LiquidGlassFlex()),
          style: LiquidGlassStyle(
            blur: 16,
            color: model.bgColor.withValues(alpha: 0.75),
            shape: .roundedRectangle(cornerRadius: model.size / 2),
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
      width: model.size,
      height: model.size,
      decoration: BoxDecoration(color: model.bgColor, shape: .circle),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: buttonContent,
      ),
    );
  }
}