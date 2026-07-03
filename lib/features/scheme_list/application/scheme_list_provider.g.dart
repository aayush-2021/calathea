// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheme_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(schemeListRepository)
final schemeListRepositoryProvider = SchemeListRepositoryProvider._();

final class SchemeListRepositoryProvider
    extends
        $FunctionalProvider<
          SchemeListRepository,
          SchemeListRepository,
          SchemeListRepository
        >
    with $Provider<SchemeListRepository> {
  SchemeListRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'schemeListRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$schemeListRepositoryHash();

  @$internal
  @override
  $ProviderElement<SchemeListRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SchemeListRepository create(Ref ref) {
    return schemeListRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SchemeListRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SchemeListRepository>(value),
    );
  }
}

String _$schemeListRepositoryHash() =>
    r'a075f5d95cfa5a098d6cfb6b57fa63d143ce3cfa';

/// Manages paginated loading of the scheme list. Loads the first page
/// on build and exposes [loadMore] for infinite-scroll consumers.

@ProviderFor(SchemeList)
final schemeListProvider = SchemeListProvider._();

/// Manages paginated loading of the scheme list. Loads the first page
/// on build and exposes [loadMore] for infinite-scroll consumers.
final class SchemeListProvider
    extends $AsyncNotifierProvider<SchemeList, List<MutualFundScheme>> {
  /// Manages paginated loading of the scheme list. Loads the first page
  /// on build and exposes [loadMore] for infinite-scroll consumers.
  SchemeListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'schemeListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$schemeListHash();

  @$internal
  @override
  SchemeList create() => SchemeList();
}

String _$schemeListHash() => r'20db7fa085a349bba1ce3d974fc2a4a94534a62b';

/// Manages paginated loading of the scheme list. Loads the first page
/// on build and exposes [loadMore] for infinite-scroll consumers.

abstract class _$SchemeList extends $AsyncNotifier<List<MutualFundScheme>> {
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
