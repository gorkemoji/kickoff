import 'package:kickoff/core/animation/circular_reveal_route.dart';
import 'package:material_ui/material_ui.dart';

class NavigatorUtil {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static BuildContext? get context => navigatorKey.currentContext;

  static void push(BuildContext c, Widget s) => Navigator.push(c, MaterialPageRoute(builder: (_) => s));
  static void pushReplacement(BuildContext c, Widget s) => Navigator.pushReplacement(c, MaterialPageRoute(builder: (_) => s));
  static void pushReplacementCircularReveal(BuildContext c, Widget s, {Duration duration = const Duration(milliseconds: 750)}) =>
      Navigator.pushReplacement(c, CircularRevealPageRoute(page: s, duration: duration));
}