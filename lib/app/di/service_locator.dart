import 'package:get_it/get_it.dart';
import 'package:kickoff/app/feature/auth/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/matches/data/datasource/matches_local_datasource.dart';
import 'package:kickoff/app/feature/matches/data/datasource/matches_mock_datasource.dart';
import 'package:kickoff/app/feature/matches/data/datasource/matches_remote_datasource.dart';
import 'package:kickoff/app/feature/matches/data/repository/match_repository_impl.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_live_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/core/constant/app_config.dart';
import 'package:kickoff/core/network/dio_client.dart';
import 'package:kickoff/core/service/auth_service.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Services
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<AuthService>(() => AuthService());

  // Matches Feature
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
  sl.registerFactory<MatchCubit>(() => MatchCubit(sl<GetMatchesByDateUseCase>(), sl<GetLiveMatchesUseCase>()));

  // Auth Feature
  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl<AuthService>()));
}