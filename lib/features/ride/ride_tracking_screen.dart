import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:flutter_map/flutter_map.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';
import 'package:vio_city_clone/core/services/local_notification_service.dart';
import 'package:vio_city_clone/core/services/socket_service.dart';

class RideTrackingScreen extends StatefulWidget {
  final String rideId;
  final String otp;
  const RideTrackingScreen({super.key, required this.rideId, required this.otp});

  @override
  State<RideTrackingScreen> createState() => _RideTrackingScreenState();
}

class _RideTrackingScreenState extends State<RideTrackingScreen> {
  final _mapController = MapController();
  final _api = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
  String _status = 'pending';
  ll.LatLng _pickup = const ll.LatLng(18.23411, 75.68751);
  ll.LatLng _dest = const ll.LatLng(18.23411, 75.68751);
  ll.LatLng? _captain;
  String? _driverName;
  String? _fare;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
    _connectSocket();
  }

  Future<void> _load() async {
    try {
      final res = await _api.get('/rides/${widget.rideId}');
      if (mounted) {
        setState(() {
          _status = res.data['status'] ?? 'pending';
          _driverName = res.data['captain']?['fullname']?['firstname'] ?? 'Captain';
          _vehicle = res.data['captain']?['vehicle']?['plate'] ?? '';
          _fare = res.data['fare']?.toString() ?? '—';
          _loading = false;
          if (res.data['pickupLocation'] != null) {
            _pickup = ll.LatLng(res.data['pickupLocation']['ltd'], res.data['pickupLocation']['lng']);
          }
          if (res.data['destinationLocation'] != null) {
            _dest = ll.LatLng(res.data['destinationLocation']['ltd'], res.data['destinationLocation']['lng']);
          }
          if (res.data['captain']?['location'] != null) {
            _captain = ll.LatLng(res.data['captain']['location']['ltd'], res.data['captain']['location']['lng']);
          }
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  String? _vehicle;

  void _connectSocket() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? '';
    SocketService.ensureInit('https://uber-backend-6y2q.onrender.com');
    SocketService.connectUser(userId, 'user');
    SocketService.joinRide(widget.rideId);
    SocketService.onCaptainLocation((ltd, lng) {
      if (mounted) setState(() => _captain = ll.LatLng(ltd, lng));
    });
    SocketService.onRideConfirmed((data) {
      if (mounted) setState(() => _status = 'accepted');
    });
    SocketService.onRideStarted((data) {
      if (mounted) setState(() => _status = 'ongoing');
    });
    SocketService.onRideEnded((data) {
      if (mounted) {
        setState(() {
          _status = 'completed';
          LocalNotificationService.show(
            id: 1,
            title: 'Ride Completed',
            body: 'Your trip has ended. Rate your captain.',
            rideId: widget.rideId,
          );
        });
      }
    });
    SocketService.onRideCancelled((data) {
      if (mounted) {
        setState(() {
          _status = 'cancelled';
          LocalNotificationService.show(
            id: 2,
            title: 'Ride Cancelled',
            body: 'Your ride was cancelled.',
            rideId: widget.rideId,
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VIOColors.vioBlack,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: FlutterMap(
                mapController: _mapController,
                options: MapOptions(initialCenter: _captain ?? _pickup, initialZoom: 14, minZoom: 5, maxZoom: 18),
                children: [
                  TileLayer(urlTemplate: 'https://basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}.png?key=cb1_53qn_1_1ded90b2b4f7e8ecc1762ed7'),
                  MarkerLayer(markers: [
                    Marker(point: _pickup, width: 40, height: 40, child: const Icon(Icons.trip_origin, color: VIOColors.vioGreen, size: 32)),
                    Marker(point: _dest, width: 40, height: 40, child: const Icon(Icons.location_on, color: VIOColors.vioRed, size: 32)),
                    if (_captain != null) Marker(point: _captain!, width: 36, height: 36, child: const Icon(Icons.directions_car, color: VIOColors.vioBlue, size: 28)),
                  ]),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              decoration: VIOTheme.vioCardDecoration(),
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Ride Status', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 18, fontWeight: FontWeight.w700)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: _statusColor().withOpacity(0.2), borderRadius: BorderRadius.circular(6)),
                        child: Text(_status.toUpperCase(),
                            style: TextStyle(color: _statusColor(), fontSize: 11, fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.person, color: VIOColors.vioTextSecondary, size: 18),
                      const SizedBox(width: 10),
                      Expanded(child: Text(_driverName ?? 'Captain', style: const TextStyle(color: VIOColors.vioTextPrimary, fontWeight: FontWeight.w600))),
                    ],
                  ),
                  if (_vehicle != null && _vehicle!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.directions_car, color: VIOColors.vioTextSecondary, size: 16),
                        const SizedBox(width: 8),
                        Text(_vehicle!, style: const TextStyle(color: VIOColors.vioTextSecondary, fontSize: 13)),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Fare', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 13)),
                      Text('\u20B9$_fare', style: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 20, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (_status == 'accepted') ...[
                    const Text('Pickup OTP', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 12)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: VIOColors.vioSurfaceLight, borderRadius: BorderRadius.circular(10)),
                      child: Text(widget.otp, style: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: 4)),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: _cancel,
                        style: OutlinedButton.styleFrom(foregroundColor: VIOColors.vioRed, side: const BorderSide(color: VIOColors.vioRed)),
                        child: const Text('Cancel Ride'),
                      ),
                    ),
                  ] else if (_status == 'ongoing') ...[
                    const Text('Ride in Progress', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 16, fontWeight: FontWeight.w600)),
                  ] else if (_status == 'completed') ...[
                    const Text('Ride Completed', style: TextStyle(color: VIOColors.vioGreen, fontSize: 16, fontWeight: FontWeight.w700)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor() =>
      _status == 'ongoing' ? VIOColors.vioBlue : (_status == 'accepted' ? VIOColors.vioGreen : (_status == 'cancelled' ? VIOColors.vioRed : VIOColors.vioTextMuted));

  Future<void> _cancel() async {
    try {
      await _api.post('/rides/cancel', data: {'rideId': widget.rideId});
      if (mounted) setState(() => _status = 'cancelled');
    } catch (_) {}
  }
}
