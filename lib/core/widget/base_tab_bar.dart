import 'package:kickoff/core/constant/app_colors.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class BaseTabBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final ValueChanged<int>? onReselected;
  final List<LiquidGlassTabBarItem> items;

  const BaseTabBar({super.key, required this.currentIndex, required this.onTap,
    required this.items,
    this.onReselected,
  });

  @override
  Widget build(BuildContext context) {
    return LiquidGlassTabBar(items: items, selectedIndex: currentIndex, onChanged: onTap,
      onReselected: onReselected,
      style: LiquidGlassTabBar.defaultStyle.copyWith(color: AppColors.darkGrey),
      margin: const .only(bottom: 0),
      itemStyle: const LiquidGlassTabItemStyle(selectedColor: AppColors.accent, unselectedColor: Colors.grey),
    );
  }
}