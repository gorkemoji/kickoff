import 'package:kickoff/core/util/media_query_util.dart';
import 'package:material_ui/material_ui.dart';

class BaseNetworkImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Widget? errorWidget;

  const BaseNetworkImage(
    this.url, {
      super.key, this.height, this.width, this.fit = BoxFit.cover, this.errorWidget,
    }
  );

  @override
  Widget build(BuildContext context) {
    final devicePixelRatio = MediaQueryUtil.getDevicePixelRatio(context);

    return Image.network(url, width: width, height: height, fit: fit,
      cacheHeight: height != null && height!.isFinite ? (height! * devicePixelRatio).toInt() : null,
      cacheWidth: width != null && width!.isFinite ? (width! * devicePixelRatio).toInt() : null,
      errorBuilder: (context, error, stackTrace) => errorWidget ?? const SizedBox.shrink(),
    );
  }
}