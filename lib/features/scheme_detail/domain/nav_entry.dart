import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'nav_entry.freezed.dart';
part 'nav_entry.g.dart';

final _navDateFormat = DateFormat('dd-MM-yyyy');

/// A single row from a scheme's `data` array in `GET /mf/{schemeCode}`.
///
/// Both fields are kept as the raw `String` the API returns: `nav` to avoid
/// float precision loss on a financial value, `date` because it's only ever
/// displayed or sorted, never arithmetically combined. [parsedDate] and
/// [navValue] centralize the parsing of those raw strings in one testable
/// place instead of scattering `DateFormat`/`double.parse` calls in widgets.
@freezed
abstract class NavEntry with _$NavEntry {
  const factory NavEntry({
    required String date,
    required String nav,
  }) = _NavEntry;

  const NavEntry._();

  factory NavEntry.fromJson(Map<String, dynamic> json) =>
      _$NavEntryFromJson(json);

  DateTime get parsedDate => _navDateFormat.parse(date);

  double get navValue => double.parse(nav);
}
