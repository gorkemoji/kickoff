import 'package:material_ui/material_ui.dart';

extension PaddingExtension on Widget {
  Widget paddingAll(double value) => Padding(padding: .all(value), child: this);
  Widget paddingSymmetric({double vertical = 0, double horizontal = 0}) =>
      Padding(padding: .symmetric(vertical: vertical, horizontal: horizontal), child: this);

  Widget paddingOnly({double left = 0, double top = 0, double right = 0, double bottom = 0}) =>
      Padding(padding: .only(left: left, top: top, right: right, bottom: bottom), child: this);
}