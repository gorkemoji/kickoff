import 'package:kickoff/core/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BaseBackButton extends StatelessWidget {
  const BaseBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const .only(left: 16),
      decoration: BoxDecoration(color: AppColors.darkGrey, shape: BoxShape.circle),
      child: IconButton(padding: .zero,
        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }
}