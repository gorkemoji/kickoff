import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class PlayButton extends StatelessWidget {
  final VoidCallback onPlay;

  const PlayButton({super.key, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return Container(width: 56, height: 56,
      decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
      child: IconButton(padding: .zero,
        icon: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 36),
        onPressed: onPlay,
      ),
    );
  }
}