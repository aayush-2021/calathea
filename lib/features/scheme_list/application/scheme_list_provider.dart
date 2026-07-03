import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/network_providers.dart';
import '../data/scheme_list_repository.dart';
import '../domain/mutual_fund_scheme.dart';

part 'scheme_list_provider.g.dart';

@Riverpod(keepAlive: true)
SchemeListRepository schemeListRepository(Ref ref) =>
    SchemeListRepository(ref.watch(apiClientProvider));

/// Manages paginated loading of the scheme list. Loads the first page
/// on build and exposes [loadMore] for infinite-scroll consumers.
@Riverpod(keepAlive: true)
class SchemeList extends _$SchemeList {
  static const _pageSize = 100;
  bool _hasMore = true;
  bool _loadingMore = false;

  @override
  Future<List<MutualFundScheme>> build() async {
    _hasMore = true;
    _loadingMore = false;
    return _loadPage(0);
  }

  Future<List<MutualFundScheme>> _loadPage(int offset) async {
    return ref.read(schemeListRepositoryProvider).getSchemes(
          limit: _pageSize,
          offset: offset,
        );
  }

  Future<void> loadMore() async {
    if (_loadingMore || !_hasMore) return;
    _loadingMore = true;

    final currentState = state;
    if (currentState is! AsyncData) {
      _loadingMore = false;
      return;
    }

    try {
      final currentSchemes = currentState.requireValue;
      final newSchemes = await _loadPage(currentSchemes.length);
      _hasMore = newSchemes.length >= _pageSize;
      state = AsyncData([...currentSchemes, ...newSchemes]);
    } on Object catch (error, st) {
      state = AsyncError(error, st);
    } finally {
      _loadingMore = false;
    }
  }
}
