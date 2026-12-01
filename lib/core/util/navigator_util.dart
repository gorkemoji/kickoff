import 'package:material_ui/material_ui.dart';

class NavigatorUtil {
  static void goToScreen(BuildContext c, Widget s) => Navigator.push(c, MaterialPageRoute(builder: (context) => s));
}