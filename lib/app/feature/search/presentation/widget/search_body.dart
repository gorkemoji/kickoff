import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/search/presentation/cubit/search_cubit.dart';
import 'package:kickoff/app/feature/search/presentation/widget/search_input_bar_widget.dart';
import 'package:kickoff/app/feature/search/presentation/widget/search_result_content_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class SearchBody extends StatelessWidget {
  const SearchBody({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<SearchCubit>().loadRecentSearches();

    return Column(
      crossAxisAlignment: .start,
      children: [
        BaseHeaderWidget(
          title: '',
          subtitle: context.locale.search,
        ),
        AppSpacing.md.vertical,
        const SearchInputBarWidget(),
        AppSpacing.md.vertical,
        Expanded(
          child: SingleChildScrollView(
            child: const SearchResultContentWidget(),
          ),
        )
      ],
    );
  }
}