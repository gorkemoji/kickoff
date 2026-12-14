import 'dart:async';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/search/domain/entity/search_result.dart';
import 'package:kickoff/app/feature/search/domain/usecase/clear_recent_searches_usecase.dart';
import 'package:kickoff/app/feature/search/domain/usecase/get_recent_searches_usecase.dart';
import 'package:kickoff/app/feature/search/domain/usecase/save_recent_search_usecase.dart';
import 'package:kickoff/app/feature/search/domain/usecase/search_by_name_usecase.dart';
import 'package:material_ui/material_ui.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchByNameUseCase _searchByNameUseCase;
  final GetRecentSearchesUseCase _getRecentSearchesUseCase;
  final SaveRecentSearchUseCase _saveRecentSearchUseCase;
  final ClearRecentSearchesUseCase _clearRecentSearchesUseCase;

  final TextEditingController searchController = TextEditingController();
  Timer? _debounceTimer;
  CancelToken? _cancelToken;

  SearchCubit(
    this._searchByNameUseCase,
    this._getRecentSearchesUseCase,
    this._saveRecentSearchUseCase,
    this._clearRecentSearchesUseCase,
  ) : super(const SearchInitial());

  Future<void> loadRecentSearches() async {
    final recents = await _getRecentSearchesUseCase();
    emit(SearchInitial(recentSearches: recents));
  }

  void selectQuery(String query) {
    searchController.text = query;
    search(query);
  }

  void clearSearch() {
    searchController.clear();
    onQueryChanged('');
  }

  void onQueryChanged(String query) {
    _debounceTimer?.cancel();

    if (query.trim().isEmpty) {
      _cancelToken?.cancel();
      loadRecentSearches();
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      search(query);
    });
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) return;

    _cancelToken?.cancel();
    _cancelToken = CancelToken();

    emit(const SearchLoading());

    try {
      final result = await _searchByNameUseCase(query.trim(), cancelToken: _cancelToken);
      await _saveRecentSearchUseCase(query.trim());
      final recents = await _getRecentSearchesUseCase();

      emit(SearchLoaded(query: query.trim(), result: result, recentSearches: recents));
    } catch (e) {
      if (e is DioException && CancelToken.isCancel(e)) return;
      emit(SearchError(e.toString()));
    }
  }

  Future<void> clearRecentSearches() async {
    await _clearRecentSearchesUseCase();
    loadRecentSearches();
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    _cancelToken?.cancel();
    searchController.dispose();
    return super.close();
  }
}
