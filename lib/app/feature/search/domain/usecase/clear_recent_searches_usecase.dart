import 'package:kickoff/app/feature/search/domain/repository/search_repository.dart';

class ClearRecentSearchesUseCase {
  final SearchRepository _repository;

  ClearRecentSearchesUseCase(this._repository);

  Future<void> call() async {
    await _repository.clearRecentSearches();
  }
}