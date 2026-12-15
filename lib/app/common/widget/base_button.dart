import 'package:kickoff/app/common/model/base_button_model.dart';
import 'package:material_ui/material_ui.dart';

class BaseButton extends StatelessWidget {
  final BaseButtonModel model;

  const BaseButton({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    Widget buttonContent;

    if (model.isLoading) {
      buttonContent = SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2.5, color: model.titleColor),
      );
    } else {
      buttonContent = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (model.icon != null) ...[
            Icon(model.icon, color: model.iconColor),
            const SizedBox(width: 6),
          ],
          if (model.title != null)
            Flexible(
              child: Text(
                model.title!,
                style: TextStyle(color: model.titleColor),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
        ],
      );
    }

    return ElevatedButton(
      onPressed: model.isLoading ? null : model.onTap,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(64, 48),
        backgroundColor: model.isLoading ? model.color.withValues(alpha: 0.6) : model.color,
        disabledBackgroundColor: model.color.withValues(alpha: 0.6),
        foregroundColor: model.titleColor,
        padding: const .symmetric(horizontal: 12, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: .circular(model.borderRadius)),
        side: model.borderColor != null ? BorderSide(color: model.borderColor!, width: 1) : null,
      ),
      child: buttonContent,
    );
  }
}