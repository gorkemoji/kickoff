import 'package:material_ui/material_ui.dart';

class BottomSheetUtil {
  static void show(BuildContext context, Widget sheet) {
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (context) => sheet);
  }
}