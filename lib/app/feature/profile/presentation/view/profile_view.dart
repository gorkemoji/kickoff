import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/common/widget/base_icon_leading.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/profile_body.dart';
import 'package:kickoff/app/feature/settings/presentation/view/settings_view.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/service/favorite_service.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(sl<FavoriteService>()),
      child: BaseScaffold(
        withSafeArea: true,
        appBar: BaseAppBar(
          model: BaseAppBarModel(
            leading: const BaseIconLeading(),
            actions: [
              BaseCircleButton(
                model: BaseCircleButtonModel(
                  icon: PhosphorIcons.gearBold,
                  onTap: () => NavigatorUtil.push(context, const SettingsView()),
                ),
              ),
            ],
          ),
        ),
        body: const ProfileBody(),
      ),
    );
  }
}