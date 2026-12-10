import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class AuthHeaderWidget extends StatelessWidget {
  final String title;
  final String description;

  const AuthHeaderWidget({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTypography.s24W800),
        const SizedBox(height: 8),
        Text(description, style: AppTypography.s14W400),
      ],
    );
  }
}