import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MatchRefreshContainer extends StatelessWidget {
  final RefreshCallback onRefresh;
  final Widget child;

  const MatchRefreshContainer({super.key, required this.onRefresh, required this.child});

  @override
  Widget build(BuildContext context)
    => RefreshIndicator(color: AppColors.accent, backgroundColor: AppColors.darkGrey, onRefresh: onRefresh, child: child);
}