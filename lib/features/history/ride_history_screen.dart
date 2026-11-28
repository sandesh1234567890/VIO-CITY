import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';

class RideHistoryScreen extends StatefulWidget {
  const RideHistoryScreen({super.key});

  @override
  State<RideHistoryScreen> createState() => _RideHistoryScreenState();
}

class _RideHistoryScreenState extends State<RideHistoryScreen> {
  final _api = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
  List<Map<String, dynamic>> _rides = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';
      final res = await _api.get('/rides/history',
          options: Options(headers: {'Authorization': 'Bearer $token'}));
      if (mounted) setState(() { _rides = (res.data as List).cast<Map<String, dynamic>>(); _loading = false; });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _rideItem(Map<String, dynamic> r) {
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
          const SizedBox(height: 8),
          Text(r['status']?.toString().toUpperCase() ?? 'PENDING',
              style: TextStyle(
                  color: r['status'] == 'completed' ? VIOColors.vioGreen : VIOColors.vioTextSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: OutlinedButton(
              onPressed: () => context.push('/ride/tracking?rideId=${r['_id']}&otp='),
              child: const Text('View Details'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VIOColors.vioBlack,
      appBar: AppBar(title: const Text('Trip History', style: TextStyle(fontWeight: FontWeight.w700)), centerTitle: true),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: VIOColors.vioRed))
          : _rides.isEmpty
              ? const Center(child: Text('No trips yet', style: TextStyle(color: VIOColors.vioTextSecondary)))
              : ListView(children: _rides.map(_rideItem).toList()),
    );
  }
}
