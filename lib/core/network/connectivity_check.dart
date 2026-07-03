import 'dart:io';

/// Checks whether the device has a working internet connection by attempting
/// to resolve a well-known hostname. Used by the network layer to fail fast
/// before making an API call when the device is clearly offline.
///
/// The host that is resolved defaults to [defaultHost], which is configurable
/// via the constructor so tests can supply a local/fake address.
class ConnectivityCheck {
  ConnectivityCheck({this.host = defaultHost});

  static const defaultHost = 'google.com';

  final String host;

  /// Returns `true` when [host] can be resolved (meaning the device has a
  /// working internet connection). Returns `false` on any lookup failure.
  Future<bool> isConnected() async {
    try {
      final result = await InternetAddress.lookup(host);
      return result.isNotEmpty;
    } on SocketException {
      return false;
    }
  }
}
