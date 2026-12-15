import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/register/presentation/view/register_view.dart';
import 'package:kickoff/app/feature/main/presentation/view/main_view.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          NavigatorUtil.navigatorKey.currentState?.popUntil((route) => route.isFirst);
        }
      },
      child: BlocBuilder<AuthCubit, AuthState>(
        buildWhen: (previous, current) => current is Authenticated || current is Unauthenticated || current is AuthInitial,
        builder: (context, state) {
          if (state is Authenticated) return const MainView();
          if (state is Unauthenticated) return const RegisterView();

          return BaseScaffold(
            body: Center(
              child: Lottie.asset(
                AppAssets.splashAnimation,
                fit: BoxFit.contain,
                width: MediaQueryUtil.getDeviceWidth(context),
                height: MediaQueryUtil.getDeviceHeight(context),
              ),
            ),
          );
        },
      ),
    );
  }
}
