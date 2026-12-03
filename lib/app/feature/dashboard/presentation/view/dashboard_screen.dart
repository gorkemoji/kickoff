import 'package:kickoff/app/feature/home/presentation/widget/search_button.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

@override
  Widget build(BuildContext context) {
    return BaseScaffold(
      withSafeArea: true, withSafeAreaBottom: false,
      appBar: BaseAppBar(backgroundColor: Colors.transparent, leadingWidth: 72,
        leading: Image.asset('assets/images/app_icon.png', fit: BoxFit.contain).paddingOnly(left: 16),
        actions: [SearchButton(onSearch: () {})],
        actionsRightPadding: 20,
      ),
      backgroundColor: AppColors.bgDark,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Explore', style: AppTypography.s32WBold),
          Text('LEAGUES', style: AppTypography.fS72W600)
        ],
      ),
    );
  }
}