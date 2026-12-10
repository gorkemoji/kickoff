import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/register/presentation/view/register_view.dart';
import 'package:kickoff/app/feature/home/presentation/view/home_screen.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (previous, current) => current is Authenticated || current is Unauthenticated || current is AuthInitial,
      builder: (context, state) {
        if (state is Authenticated) return const HomeScreen();
        if (state is Unauthenticated) return const RegisterView();

        return BaseScaffold(backgroundColor: AppColors.bgDark,
          body: Center(
            child: Lottie.asset(AppAssets.splashAnimation, fit: .contain,
              width: MediaQueryUtil.getDeviceWidth(context),
              height: MediaQueryUtil.getDeviceHeight(context),
            ),
          ),
        );
      },
    );
  }
}