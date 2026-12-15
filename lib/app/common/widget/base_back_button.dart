import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:material_ui/material_ui.dart';

class BaseBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  const BaseBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return BaseCircleButton(
      model: BaseCircleButtonModel(
        onTap: onTap ?? () => Navigator.pop(context),
        icon: Icons.arrow_back_ios_new_outlined,
        size: 40,
      ),
    );
  }
}