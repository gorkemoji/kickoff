import 'package:kickoff/app/feature/home/presentation/view/home_screen.dart';
import 'package:material_ui/material_ui.dart';

mixin HomeMixin on State<HomeScreen> {
  int currentIndex = 0;

  void onTabChanged(int index) {
    if (currentIndex == index) return;
    setState(() { currentIndex = index; });
  }
}