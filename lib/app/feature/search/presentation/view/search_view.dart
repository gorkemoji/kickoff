import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/widget/base_icon_leading.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/search/presentation/cubit/search_cubit.dart';
import 'package:kickoff/app/feature/search/presentation/widget/search_body.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SearchCubit>(),
      child: const BaseScaffold(
        withSafeArea: true,
        appBar: BaseAppBar(model: BaseAppBarModel(leading: BaseIconLeading())),
        body: SearchBody(),
      ),
    );
  }
}
