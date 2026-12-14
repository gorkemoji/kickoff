import 'package:kickoff/app/feature/search/domain/repository/search_repository.dart';

class GetRecentSearchesUseCase {
  final SearchRepository _repository;

  GetRecentSearchesUseCase(this._repository);

  Future<List<String>> call() async {
    return await _repository.getRecentSearches();
  }
}