import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class LeagueInfoTileWidget extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const LeagueInfoTileWidget({super.key, required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(padding: const .all(16),
      decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(padding: const .all(6),
            decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.accent, size: 18),
          ),
          const SizedBox(height: 6),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: AppTypography.s12W400.copyWith(color: AppColors.textPrimary)),
              const SizedBox(height: 2),
              Text(value, style: AppTypography.fS18W600.copyWith(color: Colors.white),
                maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}