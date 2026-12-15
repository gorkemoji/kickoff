import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/core/service/favorite_service.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final FavoriteService _favoriteService;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  StreamSubscription? _teamsSubscription;
  StreamSubscription? _matchesSubscription;

  ProfileCubit(this._favoriteService) : super(const ProfileInitial()) {
    _init();
  }

  void _init() {
    final user = _auth.currentUser;
    final email = user?.email ?? 'user@example.com';

    List<Map<String, dynamic>> currentTeams = [];
    List<Map<String, dynamic>> currentMatches = [];

    _teamsSubscription = _favoriteService.getFavoriteTeamsStream().listen((teams) {
      currentTeams = teams;
      emit(ProfileLoaded(
        email: email,
        favoriteTeams: currentTeams,
        favoriteMatches: currentMatches,
      ));
    });

    _matchesSubscription = _favoriteService.getFavoriteMatchesStream().listen((matches) {
      currentMatches = matches;
      emit(ProfileLoaded(
        email: email,
        favoriteTeams: currentTeams,
        favoriteMatches: currentMatches,
      ));
    });
  }

  @override
  Future<void> close() {
    _teamsSubscription?.cancel();
    _matchesSubscription?.cancel();
    return super.close();
  }
}
