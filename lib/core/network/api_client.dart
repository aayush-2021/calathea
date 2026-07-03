import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../features/scheme_detail/domain/scheme_detail.dart';
import '../../features/scheme_list/domain/mutual_fund_scheme.dart';
import 'dio_client.dart';

part 'api_client.g.dart';

/// Typed REST client for the endpoints this app calls on api.mfapi.in.
/// Retrofit generates the implementation, delegating JSON decoding to each
/// model's `fromJson`.
@RestApi(baseUrl: mfApiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @GET('/mf')
  Future<List<MutualFundScheme>> getSchemes(
    @Query('limit') int limit,
    @Query('offset') int offset,
  );

  @GET('/mf/search')
  Future<List<MutualFundScheme>> searchSchemes(@Query('q') String query);

  @GET('/mf/{schemeCode}')
  Future<SchemeDetail> getSchemeDetail(
    @Path('schemeCode') int schemeCode,
    @Query('startDate') String? startDate,
    @Query('endDate') String? endDate,
  );
}
