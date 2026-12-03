import 'package:kickoff/core/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class SearchButton extends StatelessWidget {
  final VoidCallback onSearch;

  const SearchButton({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onSearch, padding: .zero,
      constraints: const BoxConstraints(),
      icon: Container(padding: const .all(12),
        decoration: BoxDecoration(color: AppColors.darkGrey, shape: .circle),
        child: const Icon(PhosphorIcons.magnifyingGlass, size: 20, color: AppColors.textPrimary,),
      ),
    );
  }
}