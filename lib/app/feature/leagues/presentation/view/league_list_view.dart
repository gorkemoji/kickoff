import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class LeagueListView extends StatelessWidget {
  const LeagueListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      withSafeArea: true,
      body: Column(
        crossAxisAlignment: .start,
        children: [
          BaseHeaderWidget(
            title: context.locale.explore,
            subtitle: context.locale.league,
          ),
          const Expanded(child: Center(child: BaseNotFoundWidget())),
        ],
      ),
    );
  }
}
