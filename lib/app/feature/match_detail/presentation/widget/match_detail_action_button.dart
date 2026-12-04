import 'package:kickoff/core/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MatchDetailActionButton extends StatelessWidget {
  final VoidCallback onTap;

  const MatchDetailActionButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(width: 40, height: 40,
      decoration: BoxDecoration(color: AppColors.darkGrey, shape: BoxShape.circle),
      child: IconButton(padding: .zero, icon: const Icon(Icons.segment_rounded, color: Colors.white, size: 20),
        onPressed: onTap,
      ),
    );
  }
}