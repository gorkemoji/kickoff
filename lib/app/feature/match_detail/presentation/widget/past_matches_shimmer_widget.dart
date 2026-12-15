import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class PastMatchesShimmerWidget extends StatelessWidget {
  const PastMatchesShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.locale.pastGames,
              style: AppTypography.fS36W600,
            ),
            Shimmer.fromColors(
              baseColor: AppColors.darkGrey,
              highlightColor: Colors.white10,
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 12,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 50,
                    height: 12,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                  ),
                ],
              ),
            ),
          ],
        ),
        AppSpacing.md.vertical,
        Shimmer.fromColors(
          baseColor: AppColors.darkGrey,
          highlightColor: Colors.white10,
          child: SizedBox(
            height: 56,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: AppBorderRadius.medium.radius),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: AppBorderRadius.medium.radius),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: AppBorderRadius.medium.radius),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ).paddingSymmetric(horizontal: 16);
  }
}
