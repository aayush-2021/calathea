import '../../../core/error/failure_mapper.dart';
import '../../../core/network/api_client.dart';
import '../domain/scheme_detail.dart';

class SchemeDetailRepository {
  SchemeDetailRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<SchemeDetail> getSchemeDetail(
    int schemeCode, {
    String? startDate,
    String? endDate,
  }) async {
    try {
      return await _apiClient.getSchemeDetail(schemeCode, startDate, endDate);
    } catch (error) {
      throw mapExceptionToFailure(error);
    }
  }
}
