import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketService {
  static io.Socket? _socket;
  static String? _serverUrl;

  static void ensureInit(String serverUrl) {
    if (_socket != null && _serverUrl == serverUrl) return;
    _serverUrl = serverUrl;
    _socket?.dispose();
    _socket = io.io(serverUrl, io.OptionBuilder()
        .setTransports(['websocket', 'polling'])
        .setExtraHeaders(const {'Accept': 'application/json'})
        .disableAutoConnect()
        .build());
  }

  static void connectUser(String userId, String userType) {
    final s = _socket;
    if (s == null) return;
    if (!s.connected) s.connect();
    s.on('connect', (_) { s.emit('join', {'userId': userId, 'userType': userType}); });
    if (s.connected) s.emit('join', {'userId': userId, 'userType': userType});
  }

  static void connectCaptain(String captainId, String userType) {
    final s = _socket;
    if (s == null) return;
    if (!s.connected) s.connect();
    s.on('connect', (_) { s.emit('join', {'userId': captainId, 'userType': userType}); });
    if (s.connected) s.emit('join', {'userId': captainId, 'userType': userType});
  }

  static void joinRide(String rideId) {
    _socket?.emit('join-ride', {'rideId': rideId});
  }

  static void sendCaptainLocation(String userId, String rideId, double ltd, double lng) {
    _socket?.emit('update-location-captain', {'userId': userId, 'rideId': rideId, 'location': {'ltd': ltd, 'lng': lng}});
  }

  static void onCaptainLocation(void Function(double ltd, double lng) onLocation) {
    final s = _socket;
    s?.off('captain-location');
    s?.on('captain-location', (data) {
      try { final m = data as Map<String, dynamic>; onLocation((m['ltd'] as num).toDouble(), (m['lng'] as num).toDouble()); } catch (_) {}
    });
  }

  static void onNewRide(void Function(dynamic data) handler) {
    final s = _socket;
    s?.off('new-ride');
    s?.on('new-ride', handler);
  }

  static void onRideConfirmed(void Function(dynamic data) handler) {
    final s = _socket;
    s?.off('ride-confirmed');
    s?.on('ride-confirmed', handler);
  }

  static void onRideStarted(void Function(dynamic data) handler) {
    final s = _socket;
    s?.off('ride-started');
    s?.on('ride-started', handler);
  }

  static void onRideEnded(void Function(dynamic data) handler) {
    final s = _socket;
    s?.off('ride-ended');
    s?.on('ride-ended', handler);
  }

  static void onRideCancelled(void Function(dynamic data) handler) {
    final s = _socket;
    s?.off('ride-cancelled');
    s?.on('ride-cancelled', handler);
  }

  static void onNotification(void Function(Map<String, dynamic> data) handler) {
    final s = _socket;
    s?.off('notification');
    s?.on('notification', (data) { try { handler(Map<String, dynamic>.from(data)); } catch (_) {} });
  }

  static void offCaptainLocation() { _socket?.off('captain-location'); }

  static void disconnect() { _socket?.dispose(); _socket = null; _serverUrl = null; }
}
