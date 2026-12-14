import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:kickoff/app/feature/dashboard/domain/usecase/get_latest_news_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:kickoff/core/storage/app_storage.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final GetMatchesByDateUseCase _getMatchesByDateUseCase;
  final GetLatestNewsUseCase _getLatestNewsUseCase;

  SplashCubit(
    this._getMatchesByDateUseCase,
    this._getLatestNewsUseCase,
  ) : super(const SplashInitial());

  Future<void> initializeApp({Duration minDuration = const Duration(milliseconds: 1800)}) async {
    emit(const SplashLoading());
    FlutterNativeSplash.remove();

    final startTime = DateTime.now();

    try {
      final todayStr = DateTime.now().toApiDateString();
      await Future.wait([
        _getMatchesByDateUseCase(todayStr),
        _getLatestNewsUseCase(),
      ]).timeout(const Duration(seconds: 6));
    } catch (e) {
      debugPrint('Splash pre-fetch completed or timed out.');
    }

    final elapsed = DateTime.now().difference(startTime);
    if (elapsed < minDuration) {
      await Future.delayed(minDuration - elapsed);
    }

    final isOnboardingCompleted = await AppStorage.isOnboardingCompleted();
    emit(SplashCompleted(isOnboardingCompleted: isOnboardingCompleted));
  }
}
