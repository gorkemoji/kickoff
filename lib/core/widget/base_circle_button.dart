import 'package:material_ui/material_ui.dart';

class BaseCircleButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color bgColor;
  final IconData icon;
  final Color iconColor;
  final double size;

  const BaseCircleButton({super.key, required this.onTap, required this.bgColor,
    required this.icon, required this.iconColor, this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Container(width: size, height: size,
      decoration: BoxDecoration(color: bgColor, shape: .circle),
      child: IconButton(padding: .zero, icon: Icon(icon, color: iconColor, size: 20), onPressed: onTap),
    );
  }
}