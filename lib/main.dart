import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/cubit/locale_cubit.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/splash/presentation/view/splash_view.dart';
import 'package:kickoff/core/localization/generated/app_localizations.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await dotenv.load(fileName: ".env");
  await Hive.initFlutter();
  await Firebase.initializeApp();
  await initDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthCubit>()),
        BlocProvider(create: (_) => sl<LocaleCubit>()),
      ],
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, localeState) {
          return MaterialApp(
            navigatorKey: NavigatorUtil.navigatorKey,
            debugShowCheckedModeBanner: false,
            title: 'Kickoff',
            locale: localeState.locale,
            localizationsDelegates: [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.accent),
              textTheme: GoogleFonts.urbanistTextTheme(Theme.of(context).textTheme),
            ),
            onGenerateRoute: (settings) {
              final uri = Uri.parse(settings.name ?? '');
              final matchId = uri.queryParameters['matchId'] ?? uri.queryParameters['id'];
              if (matchId != null && matchId.isNotEmpty) {
                final targetMatch = MatchItem(
                  id: matchId,
                  status: MatchStatus.live,
                  statusDescription: 'LIVE',
                  homeTeam: const MatchTeam(id: '', name: 'Home'),
                  awayTeam: const MatchTeam(id: '', name: 'Away'),
                );
                return MaterialPageRoute(builder: (_) => MatchDetailView(match: targetMatch));
              }
              return null;
            },
            onUnknownRoute: (settings) {
              return MaterialPageRoute(builder: (_) => const SplashView());
            },
            builder: (context, child) {
              return MaterialUiCompatibilityBridge(child: child!,
              );
            },
            home: const SplashView(),
          );
        },
      ),
    );
  }
}
