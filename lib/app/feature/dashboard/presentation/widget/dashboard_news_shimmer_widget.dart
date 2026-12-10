import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class DashboardNewsShimmerWidget extends StatelessWidget {
  const DashboardNewsShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(baseColor: AppColors.darkGrey, highlightColor: Colors.white10,
      child: SizedBox(height: 180,
        child: ListView.builder(scrollDirection: Axis.horizontal,
          padding: const .symmetric(horizontal: 16), itemCount: 3,
          itemBuilder: (context, index) {
            return Container(width: 280, margin: const .only(right: 12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(20)),
            );
          },
        ),
      ),
    );
  }
}