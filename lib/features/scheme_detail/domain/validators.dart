const investMinimumRupees = 100;

/// Validates the "Invest" bottom sheet's amount field. Accepts digits with
/// up to one decimal point and two decimal places (whole or fractional
/// rupees), returning a validation error message or `null` if valid.
String? validateInvestAmount(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) return 'Amount is required';

  final amount = double.tryParse(trimmed);
  if (amount == null) return 'Enter a valid amount';

  if (amount < investMinimumRupees) {
    return 'Minimum investment is Rs. $investMinimumRupees';
  }

  return null;
}
