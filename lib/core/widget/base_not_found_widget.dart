import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class BaseNotFoundWidget extends StatelessWidget {
  const BaseNotFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.info_outline, size: 48, color: AppColors.textPrimary),
          Text('Not found.', style: AppTypography.s14W400.copyWith(color: AppColors.textPrimary)),
        ],
      )
    );
  }
}