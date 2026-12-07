import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_circle_button.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(backgroundColor: AppColors.bgDark, withSafeArea: true,
      appBar: BaseAppBar(backgroundColor: Colors.transparent,
        leading: BaseCircleButton(bgColor: AppColors.darkGrey, onTap: () => Navigator.pop(context),
          icon: Icons.arrow_back_ios_new_outlined, iconColor: AppColors.textPrimary,
        ).paddingOnly(left: 16),
      ),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(PhosphorIcons.bellSlash, size: 48, color: AppColors.textPrimary),
            const SizedBox(height: 12),
            Text('No new notifications right now.', style: AppTypography.s14W400),
          ],
        ),
      ),
    );
  }
}