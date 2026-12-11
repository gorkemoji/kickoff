import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class NotificationShimmerWidget extends StatelessWidget {
  const NotificationShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.darkGrey,
      highlightColor: Colors.white10,
      child: ListView.builder(
        padding: EdgeInsets.all(AppSpacing.lg.value),
        itemCount: 4,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: AppSpacing.md.value),
            padding: EdgeInsets.all(AppSpacing.lg.value),
            decoration: BoxDecoration(color: Colors.white, borderRadius: AppBorderRadius.extraLarge.radius),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: AppSizes.displaySmall.value,
                  height: AppSizes.displaySmall.value,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                ),
                AppSpacing.md.horizontal,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 160,
                        height: 16,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: AppBorderRadius.small.radius),
                      ),
                      AppSpacing.sm.vertical,
                      Container(
                        width: double.infinity,
                        height: 12,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: AppBorderRadius.small.radius),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
