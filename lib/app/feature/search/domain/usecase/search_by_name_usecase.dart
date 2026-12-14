import 'package:dio/dio.dart';
import 'package:kickoff/app/feature/search/domain/entity/search_result.dart';
import 'package:kickoff/app/feature/search/domain/repository/search_repository.dart';

class SearchByNameUseCase {
  final SearchRepository _repository;

  SearchByNameUseCase(this._repository);

  Future<SearchResult> call(String query, {CancelToken? cancelToken}) async {
    return await _repository.searchByName(query, cancelToken: cancelToken);
  }
}