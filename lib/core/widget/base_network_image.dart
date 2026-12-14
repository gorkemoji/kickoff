import 'package:cached_network_image/cached_network_image.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BaseNetworkImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Widget? errorWidget;
  final Widget? placeholder;

  const BaseNetworkImage(
    this.url, {
    super.key,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.errorWidget,
    this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return errorWidget ?? const SizedBox.shrink();

    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) =>
          placeholder ??
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(color: AppColors.darkGrey.withValues(alpha: 0.3), shape: .circle),
          ),
      errorWidget: (context, url, error) => errorWidget ?? const SizedBox.shrink(),
    );
  }
}