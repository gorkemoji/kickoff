import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class NotificationShimmerWidget extends StatelessWidget {
  const NotificationShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(baseColor: AppColors.darkGrey, highlightColor: Colors.white10,
      child: ListView.builder(padding: const .all(16), itemCount: 4,
        itemBuilder: (context, index) {
          return Container(margin: const .only(bottom: 12), padding: const .all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(16)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 40, height: 40,
                  decoration: const BoxDecoration(color: Colors.white, shape: .circle),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 160, height: 16,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(4)),
                      ),
                      const SizedBox(height: 8),
                      Container(width: double.infinity, height: 12,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(4)),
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