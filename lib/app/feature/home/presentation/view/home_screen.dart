import 'package:kickoff/app/feature/dashboard/presentation/view/dashboard_screen.dart';
import 'package:kickoff/app/feature/home/presentation/mixin/home_mixin.dart';
import 'package:kickoff/app/feature/home/presentation/widget/search_button.dart';
import 'package:kickoff/app/feature/matches/presentation/view/match_list_screen.dart';
import 'package:kickoff/app/feature/profile/presentation/view/profile_screen.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:kickoff/core/widget/base_tab_bar.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with HomeMixin {
  final List<Widget> _tabs = [
    const DashboardScreen(),
    const MatchListScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      appBar: BaseAppBar(backgroundColor: Colors.transparent, leadingWidth: 72,
        leading: Image.asset('assets/images/app_icon.png', fit: BoxFit.contain).paddingOnly(left: 16),
        actions: [SearchButton(onSearch: () {})],
        actionsRightPadding: 20,
      ),
      backgroundColor: AppColors.bgDark, extendBody: true,
      body: IndexedStack(index: currentIndex, children: _tabs),
      bottomNavigationBar: BaseTabBar(
        currentIndex: currentIndex,
        onTap: onTabChanged,
        items: const [
          LiquidGlassTabBarItem(icon: PhosphorIcons.house),
          LiquidGlassTabBarItem(icon: PhosphorIcons.soccerBall),
          LiquidGlassTabBarItem(icon: PhosphorIcons.person),
        ],
      ),
    );
  }
}