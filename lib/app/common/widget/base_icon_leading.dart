import 'package:kickoff/core/constant/app_assets.dart';
import 'package:material_ui/material_ui.dart';

class BaseIconLeading extends StatelessWidget {
  const BaseIconLeading({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.appIcon,
      fit: BoxFit.contain,
    );
  }
}