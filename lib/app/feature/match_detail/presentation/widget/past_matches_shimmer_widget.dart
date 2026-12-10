import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class PastMatchesShimmerWidget extends StatelessWidget {
  const PastMatchesShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(baseColor: AppColors.darkGrey,
      highlightColor: Colors.white10,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(width: 120, height: 24,
                decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(6)),
              ),
              Row(
                children: [
                  Container(width: 60, height: 16,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(4)),
                  ),
                  const SizedBox(width: 12),
                  Container(width: 60, height: 16,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(4)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(height: 60,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(16)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(16)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(16)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: 16),
    );
  }
}