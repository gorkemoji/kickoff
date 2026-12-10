import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class BaseShimmerWidget extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;
  final ShapeBorder shapeBorder;

  const BaseShimmerWidget.rectangular({super.key, this.width = double.infinity,
    required this.height, this.borderRadius = 8.0,
  }) : shapeBorder = const RoundedRectangleBorder();

  const BaseShimmerWidget.circular({super.key, required this.width,
    required this.height, this.borderRadius = 0.0,
  }) : shapeBorder = const CircleBorder();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.darkGrey,
      highlightColor: Colors.grey.shade700,
      child: Container(width: width, height: height,
        decoration: ShapeDecoration(color: AppColors.darkGrey,
          shape: shapeBorder == const CircleBorder()
              ? const CircleBorder()
              : RoundedRectangleBorder(borderRadius: .circular(borderRadius)),
        ),
      ),
    );
  }
}