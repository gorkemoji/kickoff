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
import 'package:kickoff/app/feature/league_detail/data/datasource/league_detail_local_datasource.dart';
import 'package:kickoff/app/feature/league_detail/data/datasource/league_detail_mock_datasource.dart';
import 'package:kickoff/app/feature/league_detail/data/datasource/league_detail_remote_datasource.dart';
import 'package:kickoff/app/feature/league_detail/data/repository/league_detail_repository_impl.dart';
import 'package:kickoff/app/feature/league_detail/domain/repository/league_detail_repository.dart';
import 'package:kickoff/app/feature/league_detail/domain/usecase/get_league_table_usecase.dart';
import 'package:kickoff/app/feature/league_detail/presentation/cubit/league_detail_cubit.dart';
import 'package:kickoff/app/feature/leagues/data/datasource/leagues_local_datasource.dart';
import 'package:kickoff/app/feature/leagues/data/datasource/leagues_mock_datasource.dart';
import 'package:kickoff/app/feature/leagues/data/datasource/leagues_remote_datasource.dart';
import 'package:kickoff/app/feature/leagues/data/repository/leagues_repository_impl.dart';
import 'package:kickoff/app/feature/leagues/domain/repository/leagues_repository.dart';
import 'package:kickoff/app/feature/leagues/domain/usecase/get_popular_leagues_usecase.dart';
import 'package:kickoff/app/feature/leagues/presentation/cubit/leagues_cubit.dart';
import 'package:kickoff/app/feature/main/presentation/cubit/main_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/matches/data/datasource/match_detail_local_datasource.dart';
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
import 'package:kickoff/app/feature/search/data/datasource/search_local_datasource.dart';
import 'package:kickoff/app/feature/search/data/datasource/search_mock_datasource.dart';
import 'package:kickoff/app/feature/search/data/datasource/search_remote_datasource.dart';
import 'package:kickoff/app/feature/search/data/repository/search_repository_impl.dart';
import 'package:kickoff/app/feature/search/domain/repository/search_repository.dart';
import 'package:kickoff/app/feature/search/domain/usecase/clear_recent_searches_usecase.dart';
import 'package:kickoff/app/feature/search/domain/usecase/get_recent_searches_usecase.dart';
import 'package:kickoff/app/feature/search/domain/usecase/save_recent_search_usecase.dart';
import 'package:kickoff/app/feature/search/domain/usecase/search_by_name_usecase.dart';
import 'package:kickoff/app/feature/search/presentation/cubit/search_cubit.dart';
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
  // Core & Common Services
  sl
    ..registerLazySingleton<DioClient>(() => DioClient())
    ..registerLazySingleton<AuthService>(() => AuthService())
    ..registerLazySingleton<LiveActivityService>(() => LiveActivityService())
    ..registerLazySingleton<FavoriteService>(() => FavoriteService())
    ..registerLazySingleton<NotificationService>(() => NotificationService())
    ..registerLazySingleton<LocaleService>(() => LocaleService())
    ..registerLazySingleton<LocaleCubit>(
          () => LocaleCubit(sl<LocaleService>()),
    )
    ..registerLazySingleton<DemoMatchSimulator>(
          () => DemoMatchSimulator(sl<LiveActivityService>()),
    );

  // Splash
  sl.registerFactory<SplashCubit>(
    () => SplashCubit(
      sl<GetMatchesByDateUseCase>(),
      sl<GetLatestNewsUseCase>(),
    ),
  );

  // Main
  sl.registerFactory<MainCubit>(() => MainCubit());

  // Leagues
  sl
    ..registerLazySingleton<LeaguesLocalDataSource>(
      () => LeaguesLocalDataSourceImpl(),
    )
    ..registerLazySingleton<LeaguesMockDataSource>(
      () => LeaguesMockDataSource(),
    )
    ..registerLazySingleton<LeaguesRemoteDataSource>(
      () => LeaguesRemoteDataSource(sl<DioClient>()),
    )
    ..registerLazySingleton<LeaguesRepository>(
      () => LeaguesRepositoryImpl(
        isMock: AppConfig.isMockMode,
        localDataSource: sl<LeaguesLocalDataSource>(),
        mockDataSource: sl<LeaguesMockDataSource>(),
        remoteDataSource: sl<LeaguesRemoteDataSource>(),
      ),
    )
    ..registerLazySingleton<GetPopularLeaguesUseCase>(
      () => GetPopularLeaguesUseCase(sl<LeaguesRepository>()),
    )
    ..registerFactory<LeaguesCubit>(
      () => LeaguesCubit(sl<GetPopularLeaguesUseCase>()),
    );

  // Matches
  sl
    ..registerLazySingleton<MatchesLocalDataSource>(
      () => MatchLocalDataSourceImpl(),
    )
    ..registerLazySingleton<MatchDetailLocalDataSource>(
      () => MatchDetailLocalDataSource(),
    )
    ..registerLazySingleton<MatchMockDataSource>(
      () => MatchMockDataSource(),
    )
    ..registerLazySingleton<MatchRemoteDataSource>(
      () => MatchRemoteDataSource(sl<DioClient>()),
    )
    ..registerLazySingleton<MatchRepository>(
      () => MatchRepositoryImpl(
        isMock: AppConfig.isMockMode,
        localDataSource: sl<MatchesLocalDataSource>(),
        matchDetailLocalDataSource: sl<MatchDetailLocalDataSource>(),
        mockDataSource: sl<MatchMockDataSource>(),
        remoteDataSource: sl<MatchRemoteDataSource>(),
      ),
    )
    ..registerLazySingleton<GetMatchesByDateUseCase>(
      () => GetMatchesByDateUseCase(sl<MatchRepository>()),
    )
    ..registerLazySingleton<GetLiveMatchesUseCase>(
      () => GetLiveMatchesUseCase(sl<MatchRepository>()),
    )
    ..registerLazySingleton<GetIncidentsUseCase>(
      () => GetIncidentsUseCase(sl<MatchRepository>()),
    )
    ..registerLazySingleton<GetLineupsUseCase>(
      () => GetLineupsUseCase(sl<MatchRepository>()),
    )
    ..registerLazySingleton<GetStatisticsUseCase>(
      () => GetStatisticsUseCase(sl<MatchRepository>()),
    )
    ..registerLazySingleton<GetPastMatchesUseCase>(
      () => GetPastMatchesUseCase(sl<MatchRepository>()),
    )
    ..registerFactory<MatchCubit>(
      () => MatchCubit(
        sl<GetMatchesByDateUseCase>(),
        sl<GetLiveMatchesUseCase>(),
        sl<LiveActivityService>(),
      ),
    );

  // Search
  sl
    ..registerLazySingleton<SearchLocalDataSource>(
      () => SearchLocalDataSourceImpl(),
    )
    ..registerLazySingleton<SearchMockDataSource>(
      () => SearchMockDataSource(),
    )
    ..registerLazySingleton<SearchRemoteDataSource>(
      () => SearchRemoteDataSource(sl<DioClient>()),
    )
    ..registerLazySingleton<SearchRepository>(
      () => SearchRepositoryImpl(
        isMock: AppConfig.isMockMode,
        localDataSource: sl<SearchLocalDataSource>(),
        mockDataSource: sl<SearchMockDataSource>(),
        remoteDataSource: sl<SearchRemoteDataSource>(),
      ),
    )
    ..registerLazySingleton<SearchByNameUseCase>(
      () => SearchByNameUseCase(sl<SearchRepository>()),
    )
    ..registerLazySingleton<GetRecentSearchesUseCase>(
      () => GetRecentSearchesUseCase(sl<SearchRepository>()),
    )
    ..registerLazySingleton<SaveRecentSearchUseCase>(
      () => SaveRecentSearchUseCase(sl<SearchRepository>()),
    )
    ..registerLazySingleton<ClearRecentSearchesUseCase>(
      () => ClearRecentSearchesUseCase(sl<SearchRepository>()),
    )
    ..registerFactory<SearchCubit>(
      () => SearchCubit(
        sl<SearchByNameUseCase>(),
        sl<GetRecentSearchesUseCase>(),
        sl<SaveRecentSearchUseCase>(),
        sl<ClearRecentSearchesUseCase>(),
      ),
    );

  // Match Detail
  sl.registerFactory<MatchDetailCubit>(
    () => MatchDetailCubit(
      sl<GetIncidentsUseCase>(),
      sl<GetLineupsUseCase>(),
      sl<GetStatisticsUseCase>(),
      sl<GetPastMatchesUseCase>(),
      sl<GetLiveMatchesUseCase>(),
      sl<GetMatchesByDateUseCase>(),
      sl<LiveActivityService>(),
      sl<NotificationService>(),
      sl<DemoMatchSimulator>(),
      sl<FavoriteService>(),
    ),
  );

  // Dashboard News
  sl
    ..registerLazySingleton<DashboardNewsMockDataSource>(
      () => DashboardNewsMockDataSource(),
    )
    ..registerLazySingleton<DashboardNewsRemoteDataSource>(
      () => DashboardNewsRemoteDataSource(sl<DioClient>()),
    )
    ..registerLazySingleton<DashboardNewsRepository>(
      () => DashboardNewsRepositoryImpl(
        isMock: AppConfig.isMockMode,
        mockDataSource: sl<DashboardNewsMockDataSource>(),
        remoteDataSource: sl<DashboardNewsRemoteDataSource>(),
      ),
    )
    ..registerLazySingleton<GetLatestNewsUseCase>(
      () => GetLatestNewsUseCase(sl<DashboardNewsRepository>()),
    )
    ..registerFactory<DashboardCubit>(
      () => DashboardCubit(
        sl<GetMatchesByDateUseCase>(),
        sl<GetLatestNewsUseCase>(),
        sl<GetPopularLeaguesUseCase>(),
      ),
    );

  // League Detail
  sl
    ..registerLazySingleton<LeagueDetailLocalDataSource>(
      () => LeagueDetailLocalDataSource(),
    )
    ..registerLazySingleton<LeagueDetailMockDataSource>(
      () => LeagueDetailMockDataSource(),
    )
    ..registerLazySingleton<LeagueDetailRemoteDataSource>(
      () => LeagueDetailRemoteDataSource(sl<DioClient>()),
    )
    ..registerLazySingleton<LeagueDetailRepository>(
      () => LeagueDetailRepositoryImpl(
        localDataSource: sl<LeagueDetailLocalDataSource>(),
        isMock: AppConfig.isMockMode,
        mockDataSource: sl<LeagueDetailMockDataSource>(),
        remoteDataSource: sl<LeagueDetailRemoteDataSource>(),
      ),
    )
    ..registerLazySingleton<GetLeagueTableUseCase>(
      () => GetLeagueTableUseCase(sl<LeagueDetailRepository>()),
    )
    ..registerFactory<LeagueDetailCubit>(
      () => LeagueDetailCubit(sl<GetLeagueTableUseCase>()),
    );

  // Team Detail
  sl
    ..registerLazySingleton<TeamDetailLocalDataSource>(
      () => TeamDetailLocalDataSource(),
    )
    ..registerLazySingleton<TeamDetailMockDataSource>(
      () => TeamDetailMockDataSource(),
    )
    ..registerLazySingleton<TeamDetailRemoteDataSource>(
      () => TeamDetailRemoteDataSource(sl<DioClient>()),
    )
    ..registerLazySingleton<TeamDetailRepository>(
      () => TeamDetailRepositoryImpl(
        localDataSource: sl<TeamDetailLocalDataSource>(),
        mockDataSource: sl<TeamDetailMockDataSource>(),
        remoteDataSource: sl<TeamDetailRemoteDataSource>(),
        isMock: AppConfig.isMockMode,
      ),
    )
    ..registerLazySingleton<GetTeamDetailUseCase>(
      () => GetTeamDetailUseCase(sl<TeamDetailRepository>()),
    )
    ..registerFactory<TeamDetailCubit>(
      () => TeamDetailCubit(
        sl<GetTeamDetailUseCase>(),
        sl<FavoriteService>(),
        sl<NotificationService>(),
      ),
    );

  // Auth
  sl
    ..registerLazySingleton<AuthCubit>(
      () => AuthCubit(sl<AuthService>()),
    )
    ..registerFactory<LoginCubit>(
      () => LoginCubit(sl<AuthService>()),
    )
    ..registerFactory<RegisterCubit>(
      () => RegisterCubit(sl<AuthService>()),
    )
    ..registerFactory<ResetPasswordCubit>(
      () => ResetPasswordCubit(sl<AuthService>()),
    );
}
