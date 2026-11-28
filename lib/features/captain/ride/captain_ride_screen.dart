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

class CaptainRideScreen extends StatefulWidget {
  final String rideId;
  const CaptainRideScreen({super.key, required this.rideId});

  @override
  State<CaptainRideScreen> createState() => _CaptainRideScreenState();
}

class _CaptainRideScreenState extends State<CaptainRideScreen> {
  final _mapController = MapController();
  final _api = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
  String _status = 'accepted';
  final _otpController = TextEditingController();
  bool _loading = true;
  ll.LatLng _pickup = const ll.LatLng(18.23411, 75.68751);
  ll.LatLng _dest = const ll.LatLng(18.23411, 75.68751);
  String? _riderName;
  String? _fare;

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
          _status = res.data['status'] ?? 'accepted';
          _riderName = res.data['user']?['fullname']?['firstname'] ?? 'Rider';
          _fare = res.data['fare']?.toString() ?? '—';
          _loading = false;
          if (res.data['pickupLocation'] != null) {
            _pickup = ll.LatLng(res.data['pickupLocation']['ltd'], res.data['pickupLocation']['lng']);
          }
          if (res.data['destinationLocation'] != null) {
            _dest = ll.LatLng(res.data['destinationLocation']['ltd'], res.data['destinationLocation']['lng']);
          }
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _connectSocket() async {
    final prefs = await SharedPreferences.getInstance();
    final capId = prefs.getString('userId') ?? '';
    SocketService.ensureInit('https://uber-backend-6y2q.onrender.com');
    SocketService.connectCaptain(capId, 'captain');
    SocketService.joinRide(widget.rideId);
    SocketService.onRideStarted((data) {
      if (mounted) setState(() => _status = 'ongoing');
    });
    SocketService.onRideEnded((data) {
      if (mounted) {
        setState(() {
          _status = 'completed';
          LocalNotificationService.show(
            id: 3,
            title: 'Ride Completed',
            body: 'Trip completed. You earned \u20B9$_fare.',
            rideId: widget.rideId,
          );
        });
      }
    });
    SocketService.onRideCancelled((data) {
      if (mounted) setState(() => _status = 'cancelled');
    });
  }

  Future<void> _verifyOTP() async {
    if (_otpController.text.length != 6) return;
    setState(() => _loading = true);
    try {
      await _api.get('/rides/start-ride', queryParameters: {'rideId': widget.rideId, 'otp': _otpController.text});
      if (mounted) setState(() {
        _status = 'ongoing';
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _endRide() async {
    setState(() => _loading = true);
    try {
      await _api.post('/rides/end-ride', data: {'rideId': widget.rideId});
      if (mounted) setState(() {
        _status = 'completed';
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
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
                options: MapOptions(initialCenter: _pickup, initialZoom: 14, minZoom: 5, maxZoom: 18),
                children: [
                  TileLayer(urlTemplate: 'https://basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}.png?key=cb1_53qn_1_1ded90b2b4f7e8ecc1762ed7'),
                  MarkerLayer(markers: [
                    Marker(point: _pickup, width: 40, height: 40, child: const Icon(Icons.trip_origin, color: VIOColors.vioGreen, size: 32)),
                    Marker(point: _dest, width: 40, height: 40, child: const Icon(Icons.location_on, color: VIOColors.vioRed, size: 32)),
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
                      const Text('Ride Details', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 18, fontWeight: FontWeight.w700)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _statusColor().withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          _status.toUpperCase(),
                          style: TextStyle(color: _statusColor(), fontSize: 11, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.person, color: VIOColors.vioTextSecondary, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(_riderName ?? 'Rider', style: const TextStyle(color: VIOColors.vioTextPrimary, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Fare', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 13)),
                      Text('\u20B9$_fare', style: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 20, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_status == 'accepted') ...[
                    const Text('Verify OTP to start ride', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 13)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(color: VIOColors.vioSurfaceLight, borderRadius: BorderRadius.circular(10)),
                      child: TextField(
                        controller: _otpController,
                        decoration: const InputDecoration(
                          hintText: '6-digit OTP',
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: VIOColors.vioTextMuted),
                        ),
                        style: const TextStyle(color: VIOColors.vioTextPrimary),
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _verifyOTP,
                        child: _loading
                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: VIOColors.black))
                            : const Text('Verify OTP & Start'),
                      ),
                    ),
                  ] else if (_status == 'ongoing') ...[
                    const Text('Ride in Progress', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _endRide,
                        style: ElevatedButton.styleFrom(backgroundColor: VIOColors.vioRed),
                        child: _loading
                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: VIOColors.black))
                            : const Text('End Ride'),
                      ),
                    ),
                  ] else if (_status == 'completed') ...[
                    const Text('Ride Completed', style: TextStyle(color: VIOColors.vioGreen, fontSize: 16, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(onPressed: () => context.go('/captain/home'), child: const Text('Done')),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor() => _status == 'ongoing'
      ? VIOColors.vioBlue
      : (_status == 'accepted' ? VIOColors.vioGreen : (_status == 'cancelled' ? VIOColors.vioRed : VIOColors.vioTextMuted));
}
