import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _pickup = TextEditingController();
  final _dest = TextEditingController();
  final _api = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
  String _selectedRide = 'sedan';
  bool _loading = false;
  String? _fares;

  final List<Map<String, dynamic>> _rides = [
    {'id': 'moto', 'title': 'Bike', 'key': 'moto', 'icon': Icons.directions_bike},
    {'id': 'auto', 'title': 'Auto', 'key': 'auto', 'icon': Icons.local_taxi},
    {'id': 'car', 'title': 'Go', 'key': 'car', 'icon': Icons.directions_car},
    {'id': 'sedan', 'title': 'Sedan', 'key': 'sedan', 'icon': Icons.directions_car},
    {'id': 'xl', 'title': 'XL', 'key': 'xl', 'icon': Icons.directions_car},
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VIOColors.vioBlack,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: VIOColors.vioOrange, borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.directions_car, color: VIOColors.black, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Text('VIO CITY', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 18, fontWeight: FontWeight.w800)),
                  const Spacer(),
                  IconButton(icon: const Icon(Icons.history, color: VIOColors.vioTextSecondary), onPressed: () => context.go('/history')),
                  IconButton(
                    icon: const Icon(Icons.notifications, color: VIOColors.vioTextSecondary),
                    onPressed: () => context.push('/notifications?recipientId=user&recipientModel=user'),
                  ),
                  IconButton(icon: const Icon(Icons.logout, color: VIOColors.vioTextSecondary), onPressed: () => context.go('/welcome')),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Pickup', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 12)),
                    const SizedBox(height: 8),
                    TextField(controller: _pickup, decoration: const InputDecoration(hintText: 'Enter pickup location')),
                    const SizedBox(height: 16),
                    const Text('Destination', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 12)),
                    const SizedBox(height: 8),
                    TextField(controller: _dest, decoration: const InputDecoration(hintText: 'Enter destination')),
                    const SizedBox(height: 20),
                    const Text('Ride Type', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 12)),
                    const SizedBox(height: 12),
                    SizedBox(height: 100, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: _rides.length, itemBuilder: (_, i) => _rideCard(_rides[i]))),
                    const SizedBox(height: 20),
                    if (_fares != null) ...[
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: VIOTheme.vioCardDecoration(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Estimated Fare', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 12)),
                            const SizedBox(height: 8),
                            Text('\u20B9$_fares', style: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 24, fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _book,
                        child: _loading
                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: VIOColors.black))
                            : const Text('Book Ride'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rideCard(Map<String, dynamic> r) {
    final isSelected = _selectedRide == r['id'];
    return GestureDetector(
      onTap: () => setState(() => _selectedRide = r['id'] as String),
      child: Container(
        width: 80,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: isSelected ? VIOColors.vioRed : VIOColors.vioSurfaceLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isSelected ? VIOColors.vioRed : VIOColors.vioSurfaceDivider),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(r['icon'] as IconData, color: isSelected ? VIOColors.white : VIOColors.vioTextSecondary, size: 28),
            const SizedBox(height: 8),
            Text(r['title'] as String, style: TextStyle(color: isSelected ? VIOColors.white : VIOColors.vioTextSecondary, fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Future<void> _book() async {
    if (_pickup.text.isEmpty || _dest.text.isEmpty) return;
    setState(() => _loading = true);
    try {
      final res = await _api.post('/rides/create', data: {'pickup': _pickup.text, 'destination': _dest.text, 'vehicle': _selectedRide});
      if (mounted) {
        final rideId = res.data['_id'] ?? '';
        final otp = res.data['otp'] ?? '';
        if (rideId.isNotEmpty) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('activeRideId', rideId);
          await prefs.setString('activeOtp', otp);
          context.push('/ride/tracking?rideId=$rideId&otp=$otp');
        }
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Booking failed: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}
