import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/feature/settings/presentation/widget/kvkk_body.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class KvkkView extends StatelessWidget {
  const KvkkView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      withSafeArea: true,
      appBar: BaseAppBar(
        model: BaseAppBarModel(
          leading: BaseCircleButton(
            model: BaseCircleButtonModel(
              onTap: () => Navigator.pop(context),
              icon: Icons.arrow_back_ios_new_outlined,
            ),
          ),
        ),
      ),
      body: const KvkkBody(),
    );
  }
}