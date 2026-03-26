import 'package:flutter/material.dart';
import '../../core/app_constants.dart';
import '../auth/login_screen.dart';

/// Onboarding Screen — Deep dark theme with floating 3D-like cards
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingItem> _pages = const [
    _OnboardingItem(
      title: "Premium\nSafar",
      desc: "Eng yuqori darajadagi xizmat doim siz bilan.",
      icon: Icons.workspace_premium_rounded,
      color: AppConstants.taxiYellow,
    ),
    _OnboardingItem(
      title: "Xavfsizlik\nKafolati",
      desc: "Barcha yo'nalishlar nazorat ostida. Tinch va osoyishta.",
      icon: Icons.security_rounded,
      color: AppConstants.success,
    ),
    _OnboardingItem(
      title: "Zamonaviy\nTo'lov",
      desc: "Naqd pulsiz, tez va shaffof to'lov tizimi.",
      icon: Icons.account_balance_wallet_rounded,
      color: AppConstants.info,
    ),
  ];

  void _goToLogin() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const LoginScreen(),
        transitionDuration: const Duration(milliseconds: 600),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero)
                .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutExpo)),
            child: child,
          );
        },
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.bgPrimary,
      body: Stack(
        children: [
          // Ambient background glow based on current page color
          Positioned(
            top: -100,
            right: -50,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _pages[_currentPage].color.withValues(alpha: 0.1),
                boxShadow: [
                  BoxShadow(
                    color: _pages[_currentPage].color.withValues(alpha: 0.15),
                    blurRadius: 80,
                  ),
                ],
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                // Skip Button
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: _goToLogin,
                    style: TextButton.styleFrom(
                      foregroundColor: AppConstants.textMuted,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    ),
                    child: const Text("O'tkazish", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  ),
                ),
                
                // Pages
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) => setState(() => _currentPage = index),
                    itemCount: _pages.length,
                    itemBuilder: (context, index) {
                      final item = _pages[index];
                      // Parallax/Scale effect
                      return AnimatedBuilder(
                        animation: _pageController,
                        builder: (context, child) {
                          double value = 1.0;
                          if (_pageController.position.haveDimensions) {
                            value = _pageController.page! - index;
                            value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
                          }
                          return Transform.scale(
                            scale: Curves.easeOut.transform(value),
                            child: Opacity(
                              opacity: value,
                              child: child,
                            ),
                          );
                        },
                        child: _buildPageContent(item),
                      );
                    },
                  ),
                ),
                
                // Bottom Controls
                Padding(
                  padding: const EdgeInsets.all(AppConstants.padLg),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Dots
                      Row(
                        children: List.generate(
                          _pages.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.only(right: 6),
                            height: 6,
                            width: _currentPage == index ? 24 : 6,
                            decoration: BoxDecoration(
                              color: _currentPage == index 
                                ? AppConstants.taxiYellow 
                                : AppConstants.textMuted.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                      
                      // Next/Start Button
                      GestureDetector(
                        onTap: () {
                          if (_currentPage < _pages.length - 1) {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeOutExpo,
                            );
                          } else {
                            _goToLogin();
                          }
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: _currentPage == _pages.length - 1 ? 160 : 70,
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: _currentPage == _pages.length - 1 
                                ? AppConstants.heroGradient
                                : null,
                            color: _currentPage == _pages.length - 1 
                                ? null 
                                : AppConstants.bgCardLight,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: _currentPage == _pages.length - 1
                                ? [BoxShadow(color: AppConstants.taxiOrange.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 5))]
                                : [],
                          ),
                          child: Center(
                            child: _currentPage == _pages.length - 1
                                ? const Text("Boshlash", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800))
                                : const Icon(Icons.arrow_forward_rounded, color: AppConstants.textWhite),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageContent(_OnboardingItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.padXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppConstants.bgCard,
              borderRadius: BorderRadius.circular(AppConstants.radiusLg),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 30,
                  offset: const Offset(0, 15),
                ),
              ],
            ),
            child: Icon(item.icon, size: 80, color: item.color),
          ),
          const SizedBox(height: 50),
          Text(
            item.title,
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w900,
              color: AppConstants.textWhite,
              height: 1.1,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            item.desc,
            style: const TextStyle(
              fontSize: 18,
              color: AppConstants.textMuted,
              height: 1.5,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingItem {
  final String title;
  final String desc;
  final IconData icon;
  final Color color;

  const _OnboardingItem({
    required this.title,
    required this.desc,
    required this.icon,
    required this.color,
  });
}
