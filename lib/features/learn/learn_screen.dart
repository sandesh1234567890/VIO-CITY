import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/theme/vio_design_system.dart';
import 'package:vio_city_clone/core/widgets/vio_artwork.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  String _filter = 'All';

  final List<String> _filters = const ['All', 'Riders', 'Captains', 'Safety'];

  final List<Map<String, dynamic>> _lessons = const [
    {
      'tag': 'Safety',
      'title': 'Rider safety essentials',
      'duration': '4 min',
      'icon': Icons.verified_user_outlined,
      'color': VIOColors.vioSuccess,
      'description': 'OTP checks, live tracking and the safest way to share your trip.',
      'steps': [
        'Always match the vehicle number before boarding.',
        'Share the OTP only after the captain arrives.',
        'Use live tracking and share your trip with family.',
        'Rate the ride and report anything unsafe.',
      ],
    },
    {
      'tag': 'Riders',
      'title': 'Book your first ride',
      'duration': '2 min',
      'icon': Icons.touch_app_rounded,
      'color': VIOColors.vioOrange,
      'description': 'Pickup, destination, ride type and fare — in under a minute.',
      'steps': [
        'Allow location access for an accurate pickup.',
        'Enter your destination and compare ride options.',
        'Choose the ride that fits your budget and group.',
        'Confirm the booking and track your captain live.',
      ],
    },
    {
      'tag': 'Captains',
      'title': 'Captain onboarding & earnings',
      'duration': '6 min',
      'icon': Icons.local_taxi_rounded,
      'color': VIOColors.vioRed,
      'description': 'Go online, accept requests and understand your daily earnings.',
      'steps': [
        'Complete your profile and vehicle details.',
        'Go online when you are ready to accept rides.',
        'Accept requests that match your route and availability.',
        'Track completed trips and daily earnings in the app.',
      ],
    },
    {
      'tag': 'Riders',
      'title': 'Read your fare estimate',
      'duration': '3 min',
      'icon': Icons.currency_rupee_rounded,
      'color': VIOColors.vioYellow,
      'description': 'Know what affects the fare before you confirm the ride.',
      'steps': [
        'Fare depends on distance, duration and ride type.',
        'Peak hours and demand can change the estimate.',
        'The final fare is shown before you confirm.',
        'Use trip history to compare past rides.',
      ],
    },
    {
      'tag': 'Captains',
      'title': 'Handling pickup changes',
      'duration': '3 min',
      'icon': Icons.alt_route_rounded,
      'color': VIOColors.vioBlue,
      'description': 'Keep riders informed when the pickup point changes.',
      'steps': [
        'Call or message the rider before changing the pickup point.',
        'Use a nearby landmark that is easy to find.',
        'Wait for rider confirmation before moving.',
        'Update the trip status so support can help if needed.',
      ],
    },
    {
      'tag': 'Safety',
      'title': 'Night ride checklist',
      'duration': '2 min',
      'icon': Icons.nightlight_round,
      'color': VIOColors.vioYellowLight,
      'description': 'A quick checklist for late-night rides, for riders and captains.',
      'steps': [
        'Confirm the vehicle number and captain name.',
        'Share your live trip with a trusted contact.',
        'Sit in the back seat and keep your phone charged.',
        'Use the in-app support button if something feels wrong.',
      ],
    },
  ];

  List<Map<String, dynamic>> get _visibleLessons {
    if (_filter == 'All') return _lessons;
    return _lessons.where((l) => l['tag'] == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return VioAmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        bottomNavigationBar: VioBottomNav(
          currentIndex: 1,
          onTap: (i) {
            if (i == 0) context.go('/home');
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
                    IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: VIOColors.vioTextSecondary, size: 18), onPressed: () => context.go('/home')),
                    const VioBrandLogo(size: 34, showGlow: false),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('VIO LEARN', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 15, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
                          Text('Short lessons. Better rides.', style: TextStyle(color: VIOColors.vioTextMuted, fontSize: 10.5)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                      decoration: BoxDecoration(color: VIOColors.vioOrange.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(999), border: Border.all(color: VIOColors.vioOrange.withValues(alpha: 0.25))),
                      child: const Text('2 / 6', style: TextStyle(color: VIOColors.vioOrange, fontSize: 11, fontWeight: FontWeight.w700)),
                    ),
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
                        child: VioGlassCard(
                          padding: const EdgeInsets.all(20),
                          borderColor: VIOColors.vioOrange.withValues(alpha: 0.26),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const VioLessonArtwork(icon: Icons.school_rounded, accent: VIOColors.vioOrange, size: 52),
                                  const SizedBox(width: 13),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Your learning path', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
                                        SizedBox(height: 4),
                                        Text('Keep going — you are 33% through.', style: TextStyle(color: VIOColors.vioTextMuted, fontSize: 11.5)),
                                      ],
                                    ),
                                  ),
                                  Text('33%', style: TextStyle(color: VIOColors.vioOrange, fontSize: 18, fontWeight: FontWeight.w800)),
                                ],
                              ),
                              const SizedBox(height: 16),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(value: 0.33, minHeight: 7, backgroundColor: VIOColors.vioSurfaceLight, color: VIOColors.vioOrange),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      VioEntrance(
                        delay: const Duration(milliseconds: 80),
                        child: const Text('Explore lessons', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.3)),
                      ),
                      const SizedBox(height: 12),
                      VioEntrance(
                        delay: const Duration(milliseconds: 110),
                        child: SizedBox(
                          height: 38,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _filters.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 8),
                            itemBuilder: (_, i) {
                              final active = _filter == _filters[i];
                              return GestureDetector(
                                onTap: () => setState(() => _filter = _filters[i]),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
                                  decoration: BoxDecoration(
                                    color: active ? VIOColors.vioRed : VIOColors.vioSurfaceElevated,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(color: active ? VIOColors.vioOrange : VIOColors.vioSurfaceDivider),
                                  ),
                                  child: Text(_filters[i], style: TextStyle(color: active ? Colors.white : VIOColors.vioTextSecondary, fontSize: 12, fontWeight: FontWeight.w700)),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ..._visibleLessons.asMap().entries.map(
                        (entry) => VioEntrance(
                          delay: Duration(milliseconds: 140 + (entry.key * 45)),
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _LessonCard(lesson: entry.value, onTap: () => _openLesson(entry.value)),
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

  void _openLesson(Map<String, dynamic> lesson) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final steps = lesson['steps'] as List<String>;
        return Container(
          padding: EdgeInsets.fromLTRB(22, 14, 22, 24 + MediaQuery.of(context).padding.bottom),
          decoration: const BoxDecoration(
            color: VIOColors.vioSurface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            border: Border(top: BorderSide(color: VIOColors.vioSurfaceDivider)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: VIOColors.vioSurfaceDivider, borderRadius: BorderRadius.circular(999)))),
              const SizedBox(height: 20),
              Row(
                children: [
                  VioLessonArtwork(icon: lesson['icon'] as IconData, accent: lesson['color'] as Color, size: 56),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(lesson['title'] as String, style: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 18, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text('${lesson['tag']} • ${lesson['duration']}', style: const TextStyle(color: VIOColors.vioTextMuted, fontSize: 11.5)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(lesson['description'] as String, style: const TextStyle(color: VIOColors.vioTextSecondary, fontSize: 13, height: 1.45)),
              const SizedBox(height: 18),
              const Text('What you will learn', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 13, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              for (var i = 0; i < steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(color: (lesson['color'] as Color).withValues(alpha: 0.15), shape: BoxShape.circle),
                        child: Center(child: Text('${i + 1}', style: TextStyle(color: lesson['color'] as Color, fontSize: 11, fontWeight: FontWeight.w800))),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(steps[i], style: const TextStyle(color: VIOColors.vioTextSecondary, fontSize: 12.5, height: 1.4))),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              VioPrimaryButton(
                label: 'Mark as complete',
                icon: Icons.check_rounded,
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(this.context).showSnackBar(const SnackBar(content: Text('Lesson saved to your learning path.')));
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LessonCard extends StatelessWidget {
  final Map<String, dynamic> lesson;
  final VoidCallback onTap;

  const _LessonCard({required this.lesson, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return VioGlassCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          VioLessonArtwork(icon: lesson['icon'] as IconData, accent: lesson['color'] as Color, size: 54),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lesson['title'] as String, style: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 13.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('${lesson['tag']} • ${lesson['duration']}', style: const TextStyle(color: VIOColors.vioTextMuted, fontSize: 10.5)),
                const SizedBox(height: 6),
                Text(lesson['description'] as String, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: VIOColors.vioTextSecondary, fontSize: 11.5)),
              ],
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right_rounded, color: VIOColors.vioTextMuted, size: 20),
        ],
      ),
    );
  }
}
