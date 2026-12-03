import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/register/presentation/register_screen.dart';
import 'package:kickoff/app/feature/matches/presentation/view/match_list_screen.dart';
import 'package:kickoff/core/constant/app_colors.dart';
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
        if (state is Authenticated) return const MatchListScreen();
        if (state is Unauthenticated) return const RegisterScreen();

        return BaseScaffold(
          backgroundColor: AppColors.bgDark,
          body: Center(
            child: Lottie.asset('assets/animations/splash.json', fit: BoxFit.contain,
              width: MediaQueryUtil.getDeviceWidth(context),
              height: MediaQueryUtil.getDeviceHeight(context),
            ),
          ),
        );
      },
    );
  }
}