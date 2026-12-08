import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/splash/presentation/view/splash_screen.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await dotenv.load(fileName: ".env");
  await Hive.initFlutter();
  await initDependencies();
  Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthCubit>(),
      child: MaterialApp(navigatorKey: NavigatorUtil.navigatorKey, debugShowCheckedModeBanner: false,
        title: 'Kickoff',
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('tr', 'TR'), Locale('en', 'US')],
        theme: ThemeData(colorScheme: .fromSeed(seedColor: AppColors.accent),
          textTheme: GoogleFonts.urbanistTextTheme(Theme.of(context).textTheme),
        ),
        onGenerateRoute: (settings) {
          final uri = Uri.parse(settings.name ?? '');
          final matchId = uri.queryParameters['matchId'] ?? uri.queryParameters['id'];
          if (matchId != null && matchId.isNotEmpty) {
            final targetMatch = MatchItem(id: matchId, status: MatchStatus.live,
              statusDescription: 'LIVE',
              homeTeam: const MatchTeam(id: '', name: 'Home'),
              awayTeam: const MatchTeam(id: '', name: 'Away'),
            );
            return MaterialPageRoute(builder: (_) => MatchDetailScreen(match: targetMatch));
          }
          return null;
        },
        onUnknownRoute: (settings) { return MaterialPageRoute(builder: (_) => const SplashScreen()); },
        home: const SplashScreen(),
      ),
    );
  }
}