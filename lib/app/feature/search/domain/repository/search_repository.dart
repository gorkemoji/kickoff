import 'package:dio/dio.dart';
import 'package:kickoff/app/feature/search/domain/entity/search_result.dart';

abstract class SearchRepository {
  Future<SearchResult> searchByName(String query, {CancelToken? cancelToken});
  Future<List<String>> getRecentSearches();
  Future<void> saveRecentSearch(String query);
  Future<void> clearRecentSearches();
}