// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheme_search_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The debounced search query — the search bar only writes here after the
/// user pauses typing (see [Debouncer]), so this provider (and everything
/// that watches it) only recomputes once per pause, not once per keystroke.

@ProviderFor(SchemeSearchQuery)
final schemeSearchQueryProvider = SchemeSearchQueryProvider._();

/// The debounced search query — the search bar only writes here after the
/// user pauses typing (see [Debouncer]), so this provider (and everything
/// that watches it) only recomputes once per pause, not once per keystroke.
final class SchemeSearchQueryProvider
    extends $NotifierProvider<SchemeSearchQuery, String> {
  /// The debounced search query — the search bar only writes here after the
  /// user pauses typing (see [Debouncer]), so this provider (and everything
  /// that watches it) only recomputes once per pause, not once per keystroke.
  SchemeSearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'schemeSearchQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$schemeSearchQueryHash();

  @$internal
  @override
  SchemeSearchQuery create() => SchemeSearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$schemeSearchQueryHash() => r'37fc0daad0270a7dcc8bd22399af0eef4f60fd6f';

/// The debounced search query — the search bar only writes here after the
/// user pauses typing (see [Debouncer]), so this provider (and everything
/// that watches it) only recomputes once per pause, not once per keystroke.

abstract class _$SchemeSearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Filters the loaded scheme list by the search query. If the local
/// filter returns no results, falls back to the API's `/mf/search`
/// endpoint so the user isn't limited to whatever pages have been loaded
/// so far.

@ProviderFor(FilteredSchemes)
final filteredSchemesProvider = FilteredSchemesProvider._();

/// Filters the loaded scheme list by the search query. If the local
/// filter returns no results, falls back to the API's `/mf/search`
/// endpoint so the user isn't limited to whatever pages have been loaded
/// so far.
final class FilteredSchemesProvider
    extends $AsyncNotifierProvider<FilteredSchemes, List<MutualFundScheme>> {
  /// Filters the loaded scheme list by the search query. If the local
  /// filter returns no results, falls back to the API's `/mf/search`
  /// endpoint so the user isn't limited to whatever pages have been loaded
  /// so far.
  FilteredSchemesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredSchemesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredSchemesHash();

  @$internal
  @override
  FilteredSchemes create() => FilteredSchemes();
}

String _$filteredSchemesHash() => r'3929717f6a50b11983553914f56d35c5a6ad3ab3';

/// Filters the loaded scheme list by the search query. If the local
/// filter returns no results, falls back to the API's `/mf/search`
/// endpoint so the user isn't limited to whatever pages have been loaded
/// so far.

abstract class _$FilteredSchemes
    extends $AsyncNotifier<List<MutualFundScheme>> {
  FutureOr<List<MutualFundScheme>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<MutualFundScheme>>, List<MutualFundScheme>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<MutualFundScheme>>,
                List<MutualFundScheme>
              >,
              AsyncValue<List<MutualFundScheme>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
