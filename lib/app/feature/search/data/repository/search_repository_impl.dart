import 'package:dio/dio.dart';
import 'package:kickoff/app/feature/search/data/datasource/search_local_datasource.dart';
import 'package:kickoff/app/feature/search/data/datasource/search_mock_datasource.dart';
import 'package:kickoff/app/feature/search/data/datasource/search_remote_datasource.dart';
import 'package:kickoff/app/feature/search/domain/entity/search_result.dart';
import 'package:kickoff/app/feature/search/domain/repository/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchMockDataSource mockDataSource;
  final SearchRemoteDataSource remoteDataSource;
  final SearchLocalDataSource localDataSource;
  final bool isMock;

  SearchRepositoryImpl({
    required this.mockDataSource,
    required this.remoteDataSource,
    required this.localDataSource,
    required this.isMock,
  });

  @override
  Future<SearchResult> searchByName(String query, {CancelToken? cancelToken}) async {
    if (query.trim().isEmpty) return const SearchResult();

    if (isMock) {
      return await mockDataSource.searchByName(query);
    } else {
      try {
        return await remoteDataSource.searchByName(query, cancelToken: cancelToken);
      } catch (e) {
        if (e is DioException && CancelToken.isCancel(e)) rethrow;
        return await mockDataSource.searchByName(query);
      }
    }
  }

  @override
  Future<List<String>> getRecentSearches() async {
    return await localDataSource.getRecentSearches();
  }

  @override
  Future<void> saveRecentSearch(String query) async {
    await localDataSource.saveRecentSearch(query);
  }

  @override
  Future<void> clearRecentSearches() async {
    await localDataSource.clearRecentSearches();
  }
}
