import 'package:get_it/get_it.dart';
import 'package:kickoff/app/common/constant/app_config.dart';
import 'package:kickoff/app/common/cubit/locale_cubit.dart';
import 'package:kickoff/app/common/service/demo_match_simulator.dart';
import 'package:kickoff/app/common/service/live_activity_service.dart';
import 'package:kickoff/app/feature/auth/login/presentation/cubit/login_cubit.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/register/presentation/cubit/register_cubit.dart';
import 'package:kickoff/app/feature/auth/reset_password/presentation/cubit/reset_password_cubit.dart';
import 'package:kickoff/app/feature/dashboard/data/datasource/dashboard_news_mock_datasource.dart';
import 'package:kickoff/app/feature/dashboard/data/datasource/dashboard_news_remote_datasource.dart';
import 'package:kickoff/app/feature/dashboard/data/repository/dashboard_news_repository_impl.dart';
import 'package:kickoff/app/feature/dashboard/domain/repository/dashboard_news_repository.dart';
import 'package:kickoff/app/feature/dashboard/domain/usecase/get_latest_news_usecase.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/league_detail/data/datasource/league_detail_mock_datasource.dart';
import 'package:kickoff/app/feature/league_detail/data/datasource/league_detail_remote_datasource.dart';
import 'package:kickoff/app/feature/league_detail/data/repository/league_detail_repository_impl.dart';
import 'package:kickoff/app/feature/league_detail/domain/repository/league_detail_repository.dart';
import 'package:kickoff/app/feature/league_detail/domain/usecase/get_league_table_usecase.dart';
import 'package:kickoff/app/feature/league_detail/presentation/cubit/league_detail_cubit.dart';
import 'package:kickoff/app/feature/main/presentation/cubit/main_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/matches/data/datasource/matches_local_datasource.dart';
import 'package:kickoff/app/feature/matches/data/datasource/matches_mock_datasource.dart';
import 'package:kickoff/app/feature/matches/data/datasource/matches_remote_datasource.dart';
import 'package:kickoff/app/feature/matches/data/repository/match_repository_impl.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_incidents_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_lineups_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_live_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_past_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_statistics_usecase.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/app/feature/splash/presentation/cubit/splash_cubit.dart';
import 'package:kickoff/app/feature/team_detail/data/datasource/team_detail_local_datasource.dart';
import 'package:kickoff/app/feature/team_detail/data/datasource/team_detail_mock_datasource.dart';
import 'package:kickoff/app/feature/team_detail/data/datasource/team_detail_remote_datasource.dart';
import 'package:kickoff/app/feature/team_detail/data/repository/team_detail_repository_impl.dart';
import 'package:kickoff/app/feature/team_detail/domain/repository/team_detail_repository.dart';
import 'package:kickoff/app/feature/team_detail/domain/usecase/get_team_detail_usecase.dart';
import 'package:kickoff/app/feature/team_detail/presentation/cubit/team_detail_cubit.dart';
import 'package:kickoff/core/network/dio_client.dart';
import 'package:kickoff/core/service/auth_service.dart';
import 'package:kickoff/core/service/favorite_service.dart';
import 'package:kickoff/core/service/locale_service.dart';
import 'package:kickoff/core/service/notification_service.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Services
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<AuthService>(() => AuthService());
  sl.registerLazySingleton<LiveActivityService>(() => LiveActivityService());
  sl.registerLazySingleton<FavoriteService>(() => FavoriteService());
  sl.registerLazySingleton<NotificationService>(() => NotificationService());
  sl.registerLazySingleton<LocaleService>(() => LocaleService());
  sl.registerLazySingleton<LocaleCubit>(() => LocaleCubit(sl<LocaleService>()));
  sl.registerLazySingleton<DemoMatchSimulator>(() => DemoMatchSimulator(sl<LiveActivityService>()));

  // Splash
  sl.registerFactory<SplashCubit>(() => SplashCubit(sl<GetMatchesByDateUseCase>(), sl<GetLatestNewsUseCase>()));

  // Main
  sl.registerFactory<MainCubit>(() => MainCubit());

  // Matches
  sl.registerLazySingleton<MatchesLocalDataSource>(() => MatchLocalDataSourceImpl());
  sl.registerLazySingleton<MatchMockDataSource>(() => MatchMockDataSource());
  sl.registerLazySingleton<MatchRemoteDataSource>(() => MatchRemoteDataSource(sl<DioClient>()));

  sl.registerLazySingleton<MatchRepository>(() =>
    MatchRepositoryImpl(isMock: AppConfig.isMockMode,
      localDataSource: sl<MatchesLocalDataSource>(),
      mockDataSource: sl<MatchMockDataSource>(),
      remoteDataSource: sl<MatchRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<GetMatchesByDateUseCase>(() => GetMatchesByDateUseCase(sl<MatchRepository>()));
  sl.registerLazySingleton<GetLiveMatchesUseCase>(() => GetLiveMatchesUseCase(sl<MatchRepository>()));
  sl.registerLazySingleton<GetIncidentsUseCase>(() => GetIncidentsUseCase(sl<MatchRepository>()));
  sl.registerLazySingleton<GetLineupsUseCase>(() => GetLineupsUseCase(sl<MatchRepository>()));
  sl.registerLazySingleton<GetStatisticsUseCase>(() => GetStatisticsUseCase(sl<MatchRepository>()));
  sl.registerLazySingleton<GetPastMatchesUseCase>(() => GetPastMatchesUseCase(sl<MatchRepository>()));

  sl.registerFactory<MatchCubit>(() =>
    MatchCubit(
      sl<GetMatchesByDateUseCase>(),
      sl<GetLiveMatchesUseCase>(),
      sl<LiveActivityService>(),
    )
  );

  sl.registerFactory<MatchDetailCubit>(() =>
    MatchDetailCubit(
      sl<GetIncidentsUseCase>(),
      sl<GetLineupsUseCase>(),
      sl<GetStatisticsUseCase>(),
      sl<GetPastMatchesUseCase>(),
      sl<GetLiveMatchesUseCase>(),
      sl<GetMatchesByDateUseCase>(),
      sl<LiveActivityService>(),
      sl<NotificationService>(),
      sl<DemoMatchSimulator>(),
    )
  );

  // Dashboard News
  sl.registerLazySingleton<DashboardNewsMockDataSource>(() => DashboardNewsMockDataSource());
  sl.registerLazySingleton<DashboardNewsRemoteDataSource>(() => DashboardNewsRemoteDataSource(sl<DioClient>()));

  sl.registerLazySingleton<DashboardNewsRepository>(() =>
    DashboardNewsRepositoryImpl(isMock: AppConfig.isMockMode,
      mockDataSource: sl<DashboardNewsMockDataSource>(),
      remoteDataSource: sl<DashboardNewsRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<GetLatestNewsUseCase>(() => GetLatestNewsUseCase(sl<DashboardNewsRepository>()));
  sl.registerFactory<DashboardCubit>(() => DashboardCubit(sl<GetMatchesByDateUseCase>(), sl<GetLatestNewsUseCase>()));

  // League Detail
  sl.registerLazySingleton<LeagueDetailMockDataSource>(() => LeagueDetailMockDataSource());
  sl.registerLazySingleton<LeagueDetailRemoteDataSource>(() => LeagueDetailRemoteDataSource(sl<DioClient>()));

  sl.registerLazySingleton<LeagueDetailRepository>(() =>
    LeagueDetailRepositoryImpl(isMock: AppConfig.isMockMode,
      mockDataSource: sl<LeagueDetailMockDataSource>(),
      remoteDataSource: sl<LeagueDetailRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<GetLeagueTableUseCase>(() => GetLeagueTableUseCase(sl<LeagueDetailRepository>()));
  sl.registerFactory<LeagueDetailCubit>(() => LeagueDetailCubit(sl<GetLeagueTableUseCase>()));

  // Team Detail
  sl.registerLazySingleton<TeamDetailLocalDataSource>(() => TeamDetailLocalDataSource());
  sl.registerLazySingleton<TeamDetailMockDataSource>(() => TeamDetailMockDataSource());
  sl.registerLazySingleton<TeamDetailRemoteDataSource>(() => TeamDetailRemoteDataSource(sl<DioClient>()));

  sl.registerLazySingleton<TeamDetailRepository>(() =>
    TeamDetailRepositoryImpl(isMock: AppConfig.isMockMode,
      localDataSource: sl<TeamDetailLocalDataSource>(),
      mockDataSource: sl<TeamDetailMockDataSource>(),
      remoteDataSource: sl<TeamDetailRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<GetTeamDetailUseCase>(() => GetTeamDetailUseCase(sl<TeamDetailRepository>()));
  sl.registerFactory<TeamDetailCubit>(() =>
    TeamDetailCubit(
      sl<GetTeamDetailUseCase>(),
      sl<FavoriteService>(),
      sl<NotificationService>(),
    )
  );

  // Auth
  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl<AuthService>()));
  sl.registerFactory<LoginCubit>(() => LoginCubit(sl<AuthService>()));
  sl.registerFactory<RegisterCubit>(() => RegisterCubit(sl<AuthService>()));
  sl.registerFactory<ResetPasswordCubit>(() => ResetPasswordCubit(sl<AuthService>()));
}
