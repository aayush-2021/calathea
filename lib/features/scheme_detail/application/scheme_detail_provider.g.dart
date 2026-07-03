// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheme_detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(schemeDetailRepository)
final schemeDetailRepositoryProvider = SchemeDetailRepositoryProvider._();

final class SchemeDetailRepositoryProvider
    extends
        $FunctionalProvider<
          SchemeDetailRepository,
          SchemeDetailRepository,
          SchemeDetailRepository
        >
    with $Provider<SchemeDetailRepository> {
  SchemeDetailRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'schemeDetailRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$schemeDetailRepositoryHash();

  @$internal
  @override
  $ProviderElement<SchemeDetailRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SchemeDetailRepository create(Ref ref) {
    return schemeDetailRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SchemeDetailRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SchemeDetailRepository>(value),
    );
  }
}

String _$schemeDetailRepositoryHash() =>
    r'0219c7448a01126ea1b1fea9f230d58ba34970a0';

@ProviderFor(schemeDetail)
final schemeDetailProvider = SchemeDetailFamily._();

final class SchemeDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<SchemeDetail>,
          SchemeDetail,
          FutureOr<SchemeDetail>
        >
    with $FutureModifier<SchemeDetail>, $FutureProvider<SchemeDetail> {
  SchemeDetailProvider._({
    required SchemeDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'schemeDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$schemeDetailHash();

  @override
  String toString() {
    return r'schemeDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SchemeDetail> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SchemeDetail> create(Ref ref) {
    final argument = this.argument as int;
    return schemeDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SchemeDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$schemeDetailHash() => r'ddabdca3a196ac5e6e3aee8cdaf8515b505a1109';

final class SchemeDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<SchemeDetail>, int> {
  SchemeDetailFamily._()
    : super(
        retry: null,
        name: r'schemeDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SchemeDetailProvider call(int schemeCode) =>
      SchemeDetailProvider._(argument: schemeCode, from: this);

  @override
  String toString() => r'schemeDetailProvider';
}
