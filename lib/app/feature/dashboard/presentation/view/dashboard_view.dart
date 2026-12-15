import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/common/widget/base_icon_leading.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_body.dart';
import 'package:kickoff/app/feature/notification/presentation/view/notification_view.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<DashboardCubit>()..loadDashboard(),
      child: BaseScaffold(
        withSafeArea: false,
        appBar: BaseAppBar(
          model: BaseAppBarModel(
            leading: const BaseIconLeading(),
            actions: [
              BaseCircleButton(
                model: BaseCircleButtonModel(
                  icon: PhosphorIcons.bellBold,
                  onTap: () => NavigatorUtil.push(context, const NotificationView()),
                ),
              ),
            ],
          ),
        ),
        body: const DashboardBody(),
      ),
    );
  }
}