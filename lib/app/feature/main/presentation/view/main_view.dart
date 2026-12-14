import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/main/presentation/constant/main_tab.dart';
import 'package:kickoff/app/feature/main/presentation/cubit/main_cubit.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:kickoff/core/widget/base_tab_bar.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MainCubit>(),
      child: BlocBuilder<MainCubit, MainState>(
        builder: (context, state) {
          return BaseScaffold(
            extendBody: true,
            body: IndexedStack(
              index: state.currentIndex,
              children: MainTab.values.map((tab) => tab.view).toList(),
            ),
            bottomNavigationBar: BaseTabBar(
              currentIndex: state.currentIndex,
              onTap: (index) => context.read<MainCubit>().changeTab(index),
              items: const [
                LiquidGlassTabBarItem(icon: PhosphorIcons.house),
                LiquidGlassTabBarItem(icon: PhosphorIcons.soccerBall),
                LiquidGlassTabBarItem(icon: PhosphorIcons.trophy),
                LiquidGlassTabBarItem(icon: PhosphorIcons.magnifyingGlassBold),
                LiquidGlassTabBarItem(icon: PhosphorIcons.person),
              ],
            ),
          );
        },
      ),
    );
  }
}