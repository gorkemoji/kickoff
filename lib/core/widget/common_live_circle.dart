import 'package:material_ui/material_ui.dart';

class CommonLiveCircle extends StatelessWidget {
  const CommonLiveCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(width: 8, height: 8,
      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
    );
  }
}