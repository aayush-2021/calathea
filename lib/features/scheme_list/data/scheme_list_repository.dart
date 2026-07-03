import '../../../core/error/failure_mapper.dart';
import '../../../core/network/api_client.dart';
import '../domain/mutual_fund_scheme.dart';

class SchemeListRepository {
  SchemeListRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<List<MutualFundScheme>> getSchemes({
    int limit = 100,
    int offset = 0,
  }) async {
    try {
      return await _apiClient.getSchemes(limit, offset);
    } catch (error) {
      throw mapExceptionToFailure(error);
    }
  }

  Future<List<MutualFundScheme>> searchSchemes(String query) async {
    try {
      return await _apiClient.searchSchemes(query);
    } catch (error) {
      throw mapExceptionToFailure(error);
    }
  }
}
