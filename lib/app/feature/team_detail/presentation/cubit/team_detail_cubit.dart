import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/team_detail/domain/entity/team_detail_item.dart';
import 'package:kickoff/app/feature/team_detail/domain/usecase/get_team_detail_usecase.dart';
import 'package:kickoff/core/service/favorite_service.dart';
import 'package:kickoff/core/service/notification_service.dart';

part 'team_detail_state.dart';

class TeamDetailCubit extends Cubit<TeamDetailState> {
  final GetTeamDetailUseCase _getTeamDetailUseCase;
  final FavoriteService _favoriteService;
  final NotificationService _notificationService;

  TeamDetailCubit(
    this._getTeamDetailUseCase,
    this._favoriteService,
    this._notificationService,
  ) : super(const TeamDetailInitial());

  Future<void> loadTeamDetail(String teamId) async {
    emit(const TeamDetailLoading());
    try {
      final teamDetail = await _getTeamDetailUseCase(teamId);
      final isFav = await _favoriteService.isTeamFavorite(teamId);
      emit(TeamDetailLoaded(teamDetail: teamDetail, isFavorite: isFav));
    } catch (e) {
      emit(TeamDetailError(e.toString()));
    }
  }

  Future<bool> toggleFavorite() async {
    if (state is! TeamDetailLoaded) return false;
    final current = state as TeamDetailLoaded;
    final team = current.teamDetail;

    await _favoriteService.toggleFavoriteTeam(
      teamId: team.id,
      teamName: team.name,
      teamLogo: team.logoUrl,
    );

    final newFav = !current.isFavorite;
    emit(current.copyWith(isFavorite: newFav));

    if (newFav) {
      await _notificationService.requestPermission();
    }
    return newFav;
  }

  void changeTab(int index) {
    if (state is TeamDetailLoaded) {
      final current = state as TeamDetailLoaded;
      emit(current.copyWith(selectedTabIndex: index));
    }
  }
}