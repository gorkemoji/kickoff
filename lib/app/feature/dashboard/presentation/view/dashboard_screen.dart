import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

@override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundColor: AppColors.bgDark,
      body: Column(),
    );
  }
}