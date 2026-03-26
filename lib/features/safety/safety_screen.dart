import 'package:flutter/material.dart';
import '../../core/app_constants.dart';

/// Xavfsizlik (Safety) Screen — Yandex Go style
class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppConstants.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Xavfsizlik',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.padLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Emergency Action Buttons Row
            Row(
              children: [
                _buildEmergencyButton(
                  icon: Icons.notification_important_rounded,
                  label: '112: tez\nyordam va\npolitsiya',
                  color: AppConstants.textMuted,
                ),
                const SizedBox(width: 16),
                _buildEmergencyButton(
                  icon: Icons.error_rounded,
                  label: 'Favqulodda\nholat',
                  color: AppConstants.textMuted,
                ),
                const SizedBox(width: 16),
                _buildEmergencyButton(
                  icon: Icons.shortcut_rounded,
                  label: 'Marshrutni\nyuborish',
                  color: AppConstants.textMuted,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Info Cards Grid (2x2)
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    title: 'Avtomobillar\nhaqida',
                    color: const Color(0xFF3A3A3C),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    title: 'Nima uchun doim\nkamarni taqish\nkerak',
                    color: const Color(0xFF3A3A3C),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    title: 'Haydash uslubi\ntahlili',
                    color: const Color(0xFF3A3A3C),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    title: 'Safar vaqtidagi\nsug\'urta',
                    color: const Color(0xFF3A3A3C),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyButton({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2E),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({required String title, required Color color}) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
        ),
      ),
    );
  }
}
