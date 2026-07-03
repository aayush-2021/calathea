import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/network_providers.dart';
import '../data/scheme_detail_repository.dart';
import '../domain/scheme_detail.dart';

part 'scheme_detail_provider.g.dart';

@Riverpod(keepAlive: true)
SchemeDetailRepository schemeDetailRepository(Ref ref) =>
    SchemeDetailRepository(ref.watch(apiClientProvider));

@riverpod
Future<SchemeDetail> schemeDetail(Ref ref, int schemeCode) {
  return ref.watch(schemeDetailRepositoryProvider).getSchemeDetail(schemeCode);
}
