import 'package:circular_reveal_animation/circular_reveal_animation.dart';
import 'package:material_ui/material_ui.dart';

class CircularRevealPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  final Offset? centerOffset;

  CircularRevealPageRoute({required this.page, this.centerOffset, super.settings,
    Duration duration = const Duration(milliseconds: 650),
  })
    : super(pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionDuration: duration, reverseTransitionDuration: duration,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curvedAnimation = CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic);
          return CircularRevealAnimation(animation: curvedAnimation, centerOffset: centerOffset, child: child);
        },
      );
}