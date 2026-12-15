part of 'leagues_cubit.dart';

abstract class LeaguesState extends Equatable {
  const LeaguesState();

  @override
  List<Object?> get props => [];
}

class LeaguesInitial extends LeaguesState {
  const LeaguesInitial();
}

class LeaguesLoading extends LeaguesState {
  const LeaguesLoading();
}

class LeaguesLoaded extends LeaguesState {
  final List<MatchGroup> leagues;

  const LeaguesLoaded({required this.leagues});

  @override
  List<Object?> get props => [leagues];
}

class LeaguesError extends LeaguesState {
  final String message;

  const LeaguesError(this.message);

  @override
  List<Object?> get props => [message];
}