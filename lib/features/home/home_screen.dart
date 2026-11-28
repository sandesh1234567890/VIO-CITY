import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/theme/vio_design_system.dart';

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
    {'id': 'moto', 'title': 'Bike', 'key': 'moto', 'icon': Icons.two_wheeler_rounded},
    {'id': 'auto', 'title': 'Auto', 'key': 'auto', 'icon': Icons.local_taxi_rounded},
    {'id': 'car', 'title': 'Go', 'key': 'car', 'icon': Icons.directions_car_rounded},
    {'id': 'sedan', 'title': 'Sedan', 'key': 'sedan', 'icon': Icons.directions_car_filled_rounded},
    {'id': 'xl', 'title': 'XL', 'key': 'xl', 'icon': Icons.airport_shuttle_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return VioAmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        bottomNavigationBar: VioBottomNav(
          currentIndex: 0,
          onTap: (i) {
            if (i == 1) context.go('/learn');
            if (i == 2) context.go('/history');
            if (i == 3) context.push('/notifications?recipientId=user&recipientModel=user');
          },
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 12, 8),
                child: Row(
                  children: [
                    const VioBrandLogo(size: 34, showGlow: false),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('VIO CITY', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 15, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
                          Text('Premium rides, made simple', style: TextStyle(color: VIOColors.vioTextMuted, fontSize: 10.5)),
                        ],
                      ),
                    ),
                    IconButton(icon: const Icon(Icons.history_rounded, color: VIOColors.vioTextSecondary), onPressed: () => context.go('/history')),
                    IconButton(icon: const Icon(Icons.notifications_none_rounded, color: VIOColors.vioTextSecondary), onPressed: () => context.push('/notifications?recipientId=user&recipientModel=user')),
                    IconButton(icon: const Icon(Icons.logout_rounded, color: VIOColors.vioTextSecondary), onPressed: () => context.go('/welcome')),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      VioEntrance(
                        child: const Text('Where to?', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.8)),
                      ),
                      const SizedBox(height: 5),
                      VioEntrance(
                        delay: const Duration(milliseconds: 60),
                        child: const Text('Set your pickup and destination to get started.', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 13)),
                      ),
                      const SizedBox(height: 20),
                      VioEntrance(
                        delay: const Duration(milliseconds: 110),
                        offsetY: 22,
                        child: VioGlassCard(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              VioTextField(controller: _pickup, label: 'Pickup', hint: 'Enter pickup location', icon: Icons.my_location_rounded),
                              const SizedBox(height: 12),
                              VioTextField(controller: _dest, label: 'Destination', hint: 'Where are you going?', icon: Icons.place_rounded),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      VioEntrance(
                        delay: const Duration(milliseconds: 160),
                        child: Row(
                          children: [
                            const Text('Choose your ride', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
                            const Spacer(),
                            Text('${_rides.length} options', style: const TextStyle(color: VIOColors.vioTextMuted, fontSize: 11)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 13),
                      VioEntrance(
                        delay: const Duration(milliseconds: 200),
                        child: SizedBox(
                          height: 104,
                          child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: _rides.length, itemBuilder: (_, i) => _rideCard(_rides[i])),
                        ),
                      ),
                      if (_fares != null) ...[
                        const SizedBox(height: 18),
                        VioEntrance(
                          delay: const Duration(milliseconds: 240),
                          child: VioGlassCard(
                            padding: const EdgeInsets.all(18),
                            child: Row(
                              children: [
                                Container(width: 44, height: 44, decoration: BoxDecoration(color: VIOColors.vioSuccess.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(13), border: Border.all(color: VIOColors.vioSuccess.withValues(alpha: 0.30))), child: const Icon(Icons.currency_rupee_rounded, color: VIOColors.vioSuccess, size: 22)),
                                const SizedBox(width: 14),
                                const Expanded(child: Text('Estimated fare', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 12))),
                                Text('\u20B9$_fares', style: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 24, fontWeight: FontWeight.w800)),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
                      VioEntrance(delay: const Duration(milliseconds: 280), child: VioPrimaryButton(label: 'Book ride', icon: Icons.arrow_forward_rounded, loading: _loading, onPressed: _book)),
                      const SizedBox(height: 18),
                      VioEntrance(
                        delay: const Duration(milliseconds: 320),
                        child: VioGlassCard(
                          onTap: () => context.push('/learn'),
                          padding: const EdgeInsets.all(16),
                          borderColor: VIOColors.vioOrange.withValues(alpha: 0.25),
                          child: Row(
                            children: [
                              Container(width: 46, height: 46, decoration: BoxDecoration(color: VIOColors.vioOrange.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.school_outlined, color: VIOColors.vioOrange, size: 23)),
                              const SizedBox(width: 13),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Learn the VIO way', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
                                    SizedBox(height: 3),
                                    Text('Safety tips, ride guides & captain training', style: TextStyle(color: VIOColors.vioTextMuted, fontSize: 11.5)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right_rounded, color: VIOColors.vioOrange, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rideCard(Map<String, dynamic> r) {
    final isSelected = _selectedRide == r['id'];
    return GestureDetector(
      onTap: () => setState(() => _selectedRide = r['id'] as String),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        width: 84,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: isSelected
              ? const LinearGradient(colors: [VIOColors.vioRed, VIOColors.vioOrangeDark])
              : LinearGradient(colors: [VIOColors.vioSurfaceElevated, VIOColors.vioSurface]),
          border: Border.all(color: isSelected ? VIOColors.vioOrange : VIOColors.vioSurfaceDivider, width: isSelected ? 1.5 : 1),
          boxShadow: isSelected ? [BoxShadow(color: VIOColors.vioRed.withValues(alpha: 0.32), blurRadius: 18, offset: const Offset(0, 7))] : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(r['icon'] as IconData, color: isSelected ? Colors.white : VIOColors.vioTextSecondary, size: 28),
            const SizedBox(height: 9),
            Text(r['title'] as String, style: TextStyle(color: isSelected ? Colors.white : VIOColors.vioTextSecondary, fontSize: 12, fontWeight: FontWeight.w700)),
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
