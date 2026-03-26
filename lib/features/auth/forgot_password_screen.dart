import 'package:flutter/material.dart';
import '../../core/app_constants.dart';
import '../../shared/widgets/location_input_field.dart';
import '../../shared/widgets/premium_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  bool _isLoading = false;

  void _sendCode() {
    setState(() => _isLoading = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _isLoading = false);
        // Show success snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Kodni SMS orqali yubordik!"),
            backgroundColor: AppConstants.success,
          ),
        );
        Navigator.pop(context);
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
                "Parolni tiklash",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppConstants.textWhite,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Telefon raqamingizni kiriting. Biz sizga tasdiqlash kodini yuboramiz.",
                style: TextStyle(
                  fontSize: 15,
                  color: AppConstants.textMuted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              
              const LocationInputField(
                hint: "Telefon raqam",
                icon: Icons.phone_android_rounded,
                iconColor: AppConstants.textMuted,
              ),
              const SizedBox(height: 40),
              
              PremiumButton(
                text: "Kodni yuborish",
                isLoading: _isLoading,
                onTap: _sendCode,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
