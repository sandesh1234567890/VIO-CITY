import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';
import 'package:vio_city_clone/core/services/local_notification_service.dart';
import 'package:vio_city_clone/core/services/socket_service.dart';

class CaptainHomeScreen extends StatefulWidget {
  const CaptainHomeScreen({super.key});

  @override
  State<CaptainHomeScreen> createState() => _CaptainHomeScreenState();
}

class _CaptainHomeScreenState extends State<CaptainHomeScreen> {
  final _api = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
  bool _isOnline = false;
  bool _loading = false;
  List<Map<String, dynamic>> _incomingRides = [];
  String? _captainId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _captainId = prefs.getString('userId') ?? '';
    SocketService.ensureInit('https://uber-backend-6y2q.onrender.com');
    SocketService.connectCaptain(_captainId ?? '', 'captain');
    SocketService.onNewRide((data) {
      if (mounted) {
        setState(() {
          _incomingRides.insert(0, data);
          LocalNotificationService.show(
            id: DateTime.now().millisecondsSinceEpoch % 100000,
            title: 'New Ride Request',
            body: '${data['pickup']} \u2192 ${data['destination']} \u20B9${data['fare']}',
            rideId: data['_id'].toString(),
          );
        });
      }
    });
  }

  Future<void> _toggleOnline(bool value) async {
    setState(() { _loading = true; });
    try {
      await _api.post('/captain/online', data: {'online': value});
      if (mounted) setState(() { _isOnline = value; _loading = false; });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _accept(String rideId) async {
    setState(() => _loading = true);
    try {
      await _api.post('/rides/confirm', data: {'rideId': rideId});
      if (mounted) {
        setState(() {
          _incomingRides.removeWhere((r) => r['_id'] == rideId);
          _loading = false;
        });
        context.push('/captain/ride?rideId=$rideId');
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VIOColors.vioBlack,
      appBar: AppBar(
        title: const Text('VIO Captain', style: TextStyle(fontWeight: FontWeight.w700)),
        centerTitle: true,
        actions: [Switch(value: _isOnline, onChanged: _loading ? null : _toggleOnline)],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: VIOColors.vioSurfaceElevated,
              child: Column(
                children: [
                  const Text('Ride Requests', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text(
                    _isOnline ? 'Online \u2022 Waiting for requests' : 'Offline \u2022 Go online to receive rides',
                    style: TextStyle(color: _isOnline ? VIOColors.vioGreen : VIOColors.vioTextMuted, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _incomingRides.isEmpty
                  ? Center(
                      child: Text(
                        _isOnline ? 'No ride requests' : 'Go online to start receiving trips',
                        style: const TextStyle(color: VIOColors.vioTextSecondary),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _incomingRides.length,
                      itemBuilder: (_, i) {
                        final r = _incomingRides[i];
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          padding: const EdgeInsets.all(16),
                          decoration: VIOTheme.vioCardDecoration(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('${r['pickup']} \u2192 ${r['destination']}',
                                      style: const TextStyle(color: VIOColors.vioTextPrimary, fontWeight: FontWeight.w600)),
                                  Text('\u20B9${r['fare']}',
                                      style: const TextStyle(color: VIOColors.vioGreen, fontWeight: FontWeight.w700)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: _loading ? null : () => _accept(r['_id']),
                                  child: const Text('Accept Ride'),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
