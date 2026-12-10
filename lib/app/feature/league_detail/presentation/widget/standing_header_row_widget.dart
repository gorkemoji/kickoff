import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class StandingHeaderRowWidget extends StatelessWidget {
  const StandingHeaderRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(8)),
      child: Row(
        children: [
          SizedBox(width: 20, child: Text('#', style: AppTypography.s12W400.copyWith(color: AppColors.accent))),
          const SizedBox(width: 12),
          Expanded(child: Text('TEAM', style: AppTypography.s12W400)),
          SizedBox(width: 30, child: Text('O', textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 30, child: Text('G', textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 30, child: Text('B', textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 30, child: Text('M', textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 35, child: Text('AV', textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 35,
            child: Text('P', textAlign: TextAlign.center, style: AppTypography.s12W400.copyWith(color: AppColors.accent)),
          ),
        ],
      ),
    );
  }
}