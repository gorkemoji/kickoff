import 'package:kickoff/app/feature/match_detail/presentation/util/incident_icon_util.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class IncidentCardWidget extends StatelessWidget {
  final IncidentItem item;

  const IncidentCardWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(margin: const .symmetric(vertical: 4, horizontal: 16),
      padding: const .symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(8)),
      child: Row(
        children: [
          SizedBox(width: 32,
            child: Text("${item.minute}'", style: AppTypography.s12W400.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
          IncidentIconUtil.getIcon(item.type),
          const SizedBox(width: 8),
          Expanded(child: Text(item.playerName, style: AppTypography.s14W400, overflow: TextOverflow.ellipsis)),
          if (item.score != null) ...[
            Text(item.score!, style: AppTypography.s12W400.copyWith(fontWeight: FontWeight.bold, color: AppColors.accent)),
          ],
        ],
      ),
    );
  }
}