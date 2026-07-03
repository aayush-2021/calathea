import 'mutual_fund_scheme.dart';

/// Case-insensitive substring match against scheme name. Pure function so
/// it's trivially unit-testable without spinning up a [ProviderContainer].
List<MutualFundScheme> filterSchemesByName(
  List<MutualFundScheme> schemes,
  String query,
) {
  final trimmed = query.trim().toLowerCase();
  if (trimmed.isEmpty) return schemes;
  return schemes
      .where((scheme) => scheme.schemeName.toLowerCase().contains(trimmed))
      .toList();
}
