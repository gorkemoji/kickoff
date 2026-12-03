import 'package:material_ui/material_ui.dart';

class NavigatorUtil {
  static void push(BuildContext c, Widget s) => Navigator.push(c, MaterialPageRoute(builder: (_) => s));
  static void pushReplacement(BuildContext c, Widget s) => Navigator.pushReplacement(c, MaterialPageRoute(builder: (_) => s));
}