import 'package:flutter/material.dart';
import '../../core/app_constants.dart';
import '../../shared/widgets/location_input_field.dart';
import '../../shared/widgets/premium_button.dart';
import '../../app_shell.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

/// Modern Dark Theme Login Screen
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  void _signIn() {
    setState(() => _isLoading = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _isLoading = false);
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, anim1, anim2) => const AppShell(),
            transitionsBuilder: (context, anim1, anim2, child) {
              return FadeTransition(opacity: anim1, child: child);
            },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.bgPrimary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.padXl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              
              // Animated Taxi Icon
              Center(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.elasticOut,
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: value,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppConstants.bgCardLight,
                          border: Border.all(color: AppConstants.taxiYellow.withValues(alpha: 0.2), width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: AppConstants.taxiYellow.withValues(alpha: 0.1),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.local_taxi_rounded,
                          size: 48,
                          color: AppConstants.taxiYellow,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 50),
              
              // Welcome Text
              const Text(
                "Xush kelibsiz",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppConstants.textWhite,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Davom etish uchun telefon raqamingizni kiriting",
                style: TextStyle(
                  fontSize: 15,
                  color: AppConstants.textMuted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              
              // Input Fields
              const LocationInputField(
                hint: "Telefon raqam",
                icon: Icons.phone_android_rounded,
                iconColor: AppConstants.textMuted,
              ),
              const SizedBox(height: 16),
              const LocationInputField(
                hint: "Parol",
                icon: Icons.lock_outline_rounded,
                iconColor: AppConstants.textMuted,
              ),
              
              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()));
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: AppConstants.taxiYellow,
                  ),
                  child: const Text(
                    "Parolni unutdingizmi?",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              
              // Action Button
              PremiumButton(
                text: "Tizimga kirish",
                isLoading: _isLoading,
                onTap: _signIn,
              ),
              const SizedBox(height: 24),
              
              // Register
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                  },
                  child: RichText(
                    text: const TextSpan(
                      text: "Hisobingiz yo'qmi? ",
                      style: TextStyle(color: AppConstants.textMuted, fontSize: 14),
                      children: [
                        TextSpan(
                          text: "Ro'yxatdan o'tish",
                          style: TextStyle(
                            color: AppConstants.taxiYellow,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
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
