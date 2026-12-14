import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class BaseTabBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<LiquidGlassTabBarItem> items;

  const BaseTabBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return LiquidGlassTabBar(
   //   height: 64,
      items: items,
      selectedIndex: currentIndex,
      onChanged: onTap,
      style: LiquidGlassTabBar.defaultDarkStyle,
      margin: const .only(bottom: 0),
      itemStyle: const LiquidGlassTabItemStyle(
        selectedColor: AppColors.accent,
        unselectedColor: AppColors.textPrimary,
       // iconSize: 20,
        //labelFontSize: 9.5,
      ),
    );
  }
}