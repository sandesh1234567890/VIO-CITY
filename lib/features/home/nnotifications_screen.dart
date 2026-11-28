import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';

class NotificationScreen extends StatefulWidget {
  final String recipientId;
  final String recipientModel;
  const NotificationScreen({super.key, required this.recipientId, required this.recipientModel});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final _api = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
  List<Map<String, dynamic>> _notifications = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final res = await _api.get('/notifications',
          queryParameters: {'recipientId': widget.recipientId, 'recipientModel': widget.recipientModel, 'page': 1, 'limit': 20});
      if (mounted) setState(() { _notifications = (res.data['notifications'] as List).cast<Map<String, dynamic>>(); _loading = false; });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _notifItem(Map<String, dynamic> n) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: VIOColors.vioRed.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
        child: const Icon(Icons.notifications, color: VIOColors.vioRed, size: 20),
      ),
      title: Text(n['title'] ?? 'Notification', style: const TextStyle(color: VIOColors.vioTextPrimary, fontWeight: FontWeight.w600)),
      subtitle: Text(n['body'] ?? '', style: const TextStyle(color: VIOColors.vioTextSecondary, fontSize: 12)),
      trailing: Text(_formatTime(n['createdAt']), style: const TextStyle(color: VIOColors.vioTextMuted, fontSize: 10)),
      onTap: () {
        final rideId = n['rideId'] ?? n['ride'];
        if (rideId != null) context.push('/ride/tracking?rideId=$rideId&otp=');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VIOColors.vioBlack,
      appBar: AppBar(
        title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.w700)),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.check_circle, color: VIOColors.vioGreen), onPressed: () {})],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: VIOColors.vioRed))
          : _notifications.isEmpty
              ? const Center(child: Text('No notifications yet', style: TextStyle(color: VIOColors.vioTextSecondary)))
              : ListView(children: _notifications.map(_notifItem).toList()),
    );
  }

  String _formatTime(dynamic iso) {
    if (iso == null) return '';
    try {
      final d = DateTime.parse(iso.toString());
      return '${DateTime.now().difference(d).inMinutes} min ago';
    } catch (_) {
      return '';
    }
  }
}
