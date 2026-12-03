import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/home/presentation/widget/search_button.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/logout_button.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      appBar: BaseAppBar(backgroundColor: Colors.transparent, leadingWidth: 72,
        leading: Image.asset('assets/images/app_icon.png', fit: BoxFit.contain).paddingOnly(left: 16),
        actions: [ LogoutButton(onLogOut: () => context.read<AuthCubit>().logout()) ],
        actionsRightPadding: 20,
      ),
      backgroundColor: AppColors.bgDark,
      body: Column(),
    );
  }
}