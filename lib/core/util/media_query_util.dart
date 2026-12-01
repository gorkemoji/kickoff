import 'package:material_ui/material_ui.dart';

class MediaQueryUtil {
  static double getDeviceWidth(BuildContext context) => MediaQuery.widthOf(context);
  static double getDeviceHeigth(BuildContext context) => MediaQuery.heightOf(context);
  static double getDevicePixelRatio(BuildContext context) => MediaQuery.devicePixelRatioOf(context);
  static double getViewInsetsBottom(BuildContext context) => MediaQuery.of(context).viewInsets.bottom;
}