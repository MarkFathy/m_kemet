/// Pure-Dart cancellation handle shared between domain, repositories, and BLoCs.
///
/// Decouples domain and presentation layers from `package:dio`.
final class RequestCancellation {
  bool _isCancelled = false;
  String? _reason;
  final List<void Function()> _listeners = <void Function()>[];

  bool get isCancelled => _isCancelled;

  String? get reason => _reason;

  void addListener(void Function() listener) {
    if (_isCancelled) {
      listener();
      return;
    }
    _listeners.add(listener);
  }

  void removeListener(void Function() listener) {
    _listeners.remove(listener);
  }

  void cancel([String? reason]) {
    if (_isCancelled) return;
    _isCancelled = true;
    _reason = reason;
    final snapshot = List<void Function()>.of(_listeners);
    _listeners.clear();
    for (final listener in snapshot) {
      listener();
    }
  }
}
