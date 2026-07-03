import 'dart:async';

/// Delays invoking [run]'s callback until no new call has arrived for
/// [delay], cancelling any pending call each time a new one comes in. Used
/// so the scheme-search box doesn't refilter 37k+ items on every keystroke.
class Debouncer {
  Debouncer({this.delay = const Duration(milliseconds: 300)});

  final Duration delay;
  Timer? _timer;

  void run(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() {
    _timer?.cancel();
  }
}
