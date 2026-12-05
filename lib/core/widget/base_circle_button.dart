import 'package:material_ui/material_ui.dart';

class BaseCircleButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color bgColor;
  final IconData icon;
  final Color iconColor;

  const BaseCircleButton({super.key, required this.onTap, required this.bgColor, required this.icon, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(margin: const .only(left: 16),
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      child: IconButton(padding: .zero, icon: Icon(icon, color: iconColor, size: 20), onPressed: onTap),
    );
  }
}