import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/core/service/favorite_service.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final FavoriteService _favoriteService;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  StreamSubscription? _favoritesSubscription;

  ProfileCubit(this._favoriteService) : super(const ProfileInitial()) { _init(); }

  void _init() {
    final user = _auth.currentUser;
    final email = user?.email ?? 'user@example.com';

    _favoritesSubscription = _favoriteService.getFavoriteTeamsStream().listen((teams) {
      emit(ProfileLoaded(email: email, favoriteTeams: teams));
    });
  }

  @override
  Future<void> close() {
    _favoritesSubscription?.cancel();
    return super.close();
  }
}