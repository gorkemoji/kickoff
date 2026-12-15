part of 'profile_cubit.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState { const ProfileInitial(); }

class ProfileLoaded extends ProfileState {
  final String email;
  final List<Map<String, dynamic>> favoriteTeams;
  final List<Map<String, dynamic>> favoriteMatches;

  const ProfileLoaded({
    required this.email,
    this.favoriteTeams = const [],
    this.favoriteMatches = const [],
  });

  @override
  List<Object?> get props => [email, favoriteTeams, favoriteMatches];
}