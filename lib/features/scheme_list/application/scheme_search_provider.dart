import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/mutual_fund_scheme.dart';
import '../domain/scheme_search.dart';
import 'scheme_list_provider.dart';

part 'scheme_search_provider.g.dart';

/// The debounced search query — the search bar only writes here after the
/// user pauses typing (see [Debouncer]), so this provider (and everything
/// that watches it) only recomputes once per pause, not once per keystroke.
@riverpod
class SchemeSearchQuery extends _$SchemeSearchQuery {
  @override
  String build() => '';

  void update(String query) => state = query;
}

/// Filters the loaded scheme list by the search query. If the local
/// filter returns no results, falls back to the API's `/mf/search`
/// endpoint so the user isn't limited to whatever pages have been loaded
/// so far.
@Riverpod(keepAlive: true)
class FilteredSchemes extends _$FilteredSchemes {
  @override
  Future<List<MutualFundScheme>> build() async {
    final query = ref.watch(schemeSearchQueryProvider);
    final trimmed = query.trim();

    final allSchemes = await ref.watch(schemeListProvider.future);

    if (trimmed.isEmpty) return allSchemes;

    final localResults = filterSchemesByName(allSchemes, query);
    if (localResults.isNotEmpty) return localResults;
    if (allSchemes.isEmpty) return [];

    return ref.read(schemeListRepositoryProvider).searchSchemes(trimmed);
  }
}
