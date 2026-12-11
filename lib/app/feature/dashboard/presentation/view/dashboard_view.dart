import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_body.dart';
import 'package:kickoff/app/feature/notification/presentation/view/notification_view.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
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
        withSafeAreaBottom: false,
        backgroundColor: AppColors.bgDark,
        appBar: BaseAppBar(
          leading: Image.asset(
            AppAssets.appIcon,
            fit: BoxFit.contain,
            height: AppSizes.displayMaximum.value,
          ).paddingOnly(left: AppSizes.body.value),
          actions: [
            BaseCircleButton(
              icon: PhosphorIcons.bellBold,
              onTap: () => NavigatorUtil.push(context, const NotificationView()),
            ),
          ],
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 100),
          child: DashboardBody(),
        ),
      ),
    );
  }
}
