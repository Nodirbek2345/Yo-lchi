import 'package:flutter/material.dart';
import '../../core/app_constants.dart';
import '../../shared/widgets/location_input_field.dart';
import '../../shared/widgets/premium_button.dart';
import '../../app_shell.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isLoading = false;

  void _signUp() {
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
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.padXl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Yangi hisob",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppConstants.textWhite,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Ilovadan foydalanish uchun ma'lumotlaringizni kiriting",
                style: TextStyle(
                  fontSize: 15,
                  color: AppConstants.textMuted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              
              const LocationInputField(
                hint: "Ismingiz",
                icon: Icons.person_outline_rounded,
                iconColor: AppConstants.textMuted,
              ),
              const SizedBox(height: 16),
              const LocationInputField(
                hint: "Telefon raqam",
                icon: Icons.phone_android_rounded,
                iconColor: AppConstants.textMuted,
              ),
              const SizedBox(height: 16),
              const LocationInputField(
                hint: "Parol o'ylab toping",
                icon: Icons.lock_outline_rounded,
                iconColor: AppConstants.textMuted,
              ),
              const SizedBox(height: 40),
              
              PremiumButton(
                text: "Ro'yxatdan o'tish",
                isLoading: _isLoading,
                onTap: _signUp,
              ),
              const SizedBox(height: 24),
              
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: RichText(
                    text: const TextSpan(
                      text: "Hisobingiz bormi? ",
                      style: TextStyle(color: AppConstants.textMuted, fontSize: 14),
                      children: [
                        TextSpan(
                          text: "Tizimga kirish",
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
