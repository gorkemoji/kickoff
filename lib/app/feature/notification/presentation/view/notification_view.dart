import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/notification/presentation/cubit/notification_cubit.dart';
import 'package:kickoff/app/feature/notification/presentation/widget/notification_body.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/service/notification_service.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationCubit(sl<NotificationService>()),
      child: BaseScaffold(
        backgroundColor: AppColors.bgDark,
        withSafeArea: true,
        appBar: BaseAppBar(
          backgroundColor: Colors.transparent,
          leading: BaseCircleButton(
            bgColor: AppColors.darkGrey,
            onTap: () => Navigator.pop(context),
            icon: Icons.arrow_back_ios_new_outlined,
            iconColor: AppColors.textPrimary,
          ).paddingOnly(left: AppSpacing.lg.value),
        ),
        body: const NotificationBody(),
      ),
    );
  }
}
