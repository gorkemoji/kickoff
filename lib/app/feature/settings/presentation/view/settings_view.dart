import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/feature/settings/presentation/widget/settings_body.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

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
      body: const SettingsBody(),
    );
  }
}