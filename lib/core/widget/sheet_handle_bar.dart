import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class SheetHandleBar extends StatelessWidget {
  const SheetHandleBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(width: 40, height: 4,
        decoration: BoxDecoration(color: Colors.white24, borderRadius: .circular(2)),
      ).paddingOnly(bottom: 16),
    );
  }
}