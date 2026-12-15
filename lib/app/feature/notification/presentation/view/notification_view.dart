import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/notification/presentation/cubit/notification_cubit.dart';
import 'package:kickoff/app/feature/notification/presentation/widget/notification_body.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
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
        body: const NotificationBody(),
      ),
    );
  }
}