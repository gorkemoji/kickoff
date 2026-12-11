import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class AuthHeaderWidget extends StatelessWidget {
  final String title;
  final String description;

  const AuthHeaderWidget({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: .start,
      children: [
        Text(title, style: AppTypography.s24W800),
        AppSpacing.sm.vertical,
        Text(description, style: AppTypography.s14W400),
      ],
    );
  }
}