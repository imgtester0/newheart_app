import 'package:flutter/material.dart';
import 'name_input_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late List<AnimationController> _floatControllers;
  late List<Animation<double>> _floatAnimations;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    // Create float animations for circles
    _floatControllers = List.generate(3, (index) {
      final duration = [3000, 4000, 3500][index];
      return AnimationController(
        duration: Duration(milliseconds: duration),
        vsync: this,
      )..repeat(reverse: true);
    });

    _floatAnimations = _floatControllers.map((controller) {
      return Tween<double>(begin: 0, end: -20).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeInOut),
      );
    }).toList();

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    for (var controller in _floatControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE0EB),
              Color(0xFFFFF5F8),
              Color(0xFFFFD6E8),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Hero Illustration
                          _buildHeroIllustration(),
                          const SizedBox(height: 60),
                          // Welcome Text
                          _buildWelcomeText(),
                          const SizedBox(height: 40),
                          // Feature Chips
                          _buildFeatureChips(),
                        ],
                      ),
                    ),
                  ),
                  // Get Started Button
                  _buildGetStartedButton(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroIllustration() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFFFE0EB).withOpacity(0.5),
            const Color(0xFFFFD6E8).withOpacity(0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Stack(
        children: [
          // Floating circles
          AnimatedBuilder(
            animation: _floatAnimations[0],
            builder: (context, child) {
              return Positioned(
                top: 40 + _floatAnimations[0].value,
                right: 40,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFC3D5),
                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _floatAnimations[1],
            builder: (context, child) {
              return Positioned(
                bottom: 60 + _floatAnimations[1].value,
                left: 30,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFE0EB),
                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _floatAnimations[2],
            builder: (context, child) {
              return Positioned(
                top: 100 + _floatAnimations[2].value,
                left: 50,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF9B7EBD).withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          ),
          // Main Icon
          Center(
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF6B9D).withOpacity(0.2),
                    blurRadius: 40,
                    spreadRadius: 20,
                  ),
                ],
              ),
              child: const Icon(
                Icons.pregnant_woman,
                size: 80,
                color: Color(0xFFFF6B9D),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeText() {
    return Column(
      children: [
        Text(
          'Welcome to',
          style: TextStyle(
            fontSize: 24,
            color: const Color(0xFF2D2D2D).withOpacity(0.6),
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'newHeart',
          style: TextStyle(
            fontSize: 42,
            color: Color(0xFFFF6B9D),
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Track your pregnancy journey with\npersonalized wellness scores',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: const Color(0xFF2D2D2D).withOpacity(0.7),
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureChips() {
    final features = [
      {'icon': Icons.checklist, 'label': 'Daily Care'},
      {'icon': Icons.bar_chart, 'label': 'Wellness Score'},
      {'icon': Icons.notifications_active, 'label': 'Reminders'},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: features.map((feature) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF6B9D).withOpacity(0.1),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                feature['icon'] as IconData,
                size: 20,
                color: const Color(0xFFFF6B9D),
              ),
              const SizedBox(width: 6),
              Text(
                feature['label'] as String,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D2D2D),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildGetStartedButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFFF6B9D),
            Color(0xFFFF8FB3),
          ],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B9D).withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                const NameInputScreen(),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
                transitionDuration: const Duration(milliseconds: 600),
              ),
            );
          },
          borderRadius: BorderRadius.circular(30),
          child: const Center(
            child: Text(
              'Get Started',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}