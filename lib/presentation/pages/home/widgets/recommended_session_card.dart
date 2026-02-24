import 'package:flutter/material.dart';

class RecommendedSessionCard extends StatelessWidget {
  final MeditationSession session;
  final VoidCallback onTap;

  const RecommendedSessionCard({
    Key? key,
    required this.session,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(session.imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.7),
              ],
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                session.duration,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                session.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  session.category,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MeditationSession {
  final String title;
  final String duration;
  final String category;
  final String imagePath;

  MeditationSession({
    required this.title,
    required this.duration,
    required this.category,
    required this.imagePath,
  });
}

List<MeditationSession> recommendedSessions = [
  MeditationSession(
    title: 'Morning Calm',
    duration: '5 MIN',
    category: 'MORNING',
    imagePath: 'assets/images/home/morning_calm.png',
  ),
  MeditationSession(
    title: 'Deep Sleep',
    duration: '10 MIN',
    category: 'SLEEP',
    imagePath: 'assets/images/home/deep_sleep.png',
  ),
  MeditationSession(
    title: 'Focus Flow',
    duration: '7 MIN',
    category: 'FOCUS',
    imagePath: 'assets/images/home/focus_flow.png',
  ),
];