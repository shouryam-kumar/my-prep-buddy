import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (idx) => setState(() => _currentPage = idx),
            children: [
              _buildPage(
                context,
                'Welcome to Exam Prep OS',
                'Your ultimate mission control for competitive exams, personalized planning and data-driven insights.',
                Icons.rocket_launch,
              ),
              _buildPage(
                context,
                'Personalized Planning',
                'Tell us your target exam and study hours, and we’ll build a dynamic daily plan for you.',
                Icons.calendar_month,
              ),
              _buildPage(
                context,
                'Data-Driven Insights',
                'Track accuracy, speed, and weak areas with advanced analytics to maximize your probability of selection.',
                Icons.analytics,
              ),
            ],
          ),
          Positioned(
            bottom: 50,
            left: Gap.pad,
            right: Gap.pad,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (idx) => _buildDot(idx == _currentPage)),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentPage < 2) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        context.go('/profile-setup');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: c.accent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                    ),
                    child: Text(
                      _currentPage == 2 ? 'Get Started' : 'Next',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: c.surface),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(BuildContext context, String title, String subtitle, IconData icon) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.all(Gap.pad * 2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 100, color: c.accent),
          const SizedBox(height: 40),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(color: c.ink, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(color: c.ink2, fontSize: 16, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    final c = context.prep;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive ? c.accent : c.lineStrong,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
