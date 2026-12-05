import 'package:material_ui/material_ui.dart';

class BaseCircleButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color bgColor;

  const BaseCircleButton({super.key, required this.onTap, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(margin: const .only(left: 16),
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      child: IconButton(padding: .zero, icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20), onPressed: onTap),
    );
  }
}