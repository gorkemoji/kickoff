import 'package:material_ui/material_ui.dart';

enum AppBorderRadius {
  none(0),
  small(8),
  medium(16),
  large(24),
  extraLarge(32),
  circular(100);

  final double value;
  const AppBorderRadius(this.value);

  BorderRadius get radius => .circular(value);
  Radius get circularRadius => .circular(value);
}