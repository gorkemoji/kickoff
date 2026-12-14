import 'package:kickoff/app/feature/search/domain/repository/search_repository.dart';

class SaveRecentSearchUseCase {
  final SearchRepository _repository;

  SaveRecentSearchUseCase(this._repository);

  Future<void> call(String query) async {
    await _repository.saveRecentSearch(query);
  }
}