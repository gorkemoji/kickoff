import 'package:kickoff/app/feature/search/presentation/widget/recent_searches_row.dart';
import 'package:kickoff/app/feature/search/presentation/widget/recent_word_card.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class RecentSearchesWidget extends StatelessWidget {
  final List<String> recentSearches;
  final Function(String query) onSelect;
  final VoidCallback onClear;

  const RecentSearchesWidget({
    super.key,
    required this.recentSearches,
    required this.onSelect,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    if (recentSearches.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RecentSearchesRow(onClear: onClear),
        AppSpacing.xs.vertical,
        RecentWordCard(recentSearches: recentSearches, onSelect: onSelect)
      ],
    );
  }
}