import 'package:kickoff/app/common/widget/common_live_circle.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class LiveBadgeWidget extends StatelessWidget {
  final String text;

  const LiveBadgeWidget({super.key, this.text = 'LIVE'});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(color: AppColors.accent, borderRadius: .circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min,
        children: [
          CommonLiveCircle(),
          const SizedBox(width: 6),
          Text(text, style: AppTypography.s14W400.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
