import 'package:material_ui/material_ui.dart';

enum AppSpacing {
  xs(4),
  sm(8),
  md(12),
  lg(16),
  xl(24),
  xxl(32);

  final double value;
  const AppSpacing(this.value);

  SizedBox get vertical => SizedBox(height: value);
  SizedBox get horizontal => SizedBox(width: value);
}