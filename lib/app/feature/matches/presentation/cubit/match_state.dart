part of 'match_cubit.dart';

abstract class MatchState extends Equatable {
  const MatchState();

  @override
  List<Object?> get props => [];
}

class MatchInitial extends MatchState { const MatchInitial(); }
class MatchLoading extends MatchState { const MatchLoading(); }

class MatchLoaded extends MatchState {
  final List<MatchGroup> groups;
  final DateTime selectedDate;
  final MatchFilter filter;
  final String? errorMessage;

  const MatchLoaded({
    required this.groups,
    required this.selectedDate,
    this.filter = MatchFilter.all,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [groups, selectedDate, filter];
}

class MatchError extends MatchState {
  final String message;
  const MatchError(this.message);

  @override
  List<Object?> get props => [message];
}