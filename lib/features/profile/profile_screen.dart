import 'package:flutter/material.dart';
import '../../core/app_constants.dart';
import '../settings/settings_screen.dart';
import '../safety/safety_screen.dart';

/// Yandex Go style Profile Screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // Avatar
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Center(
                  child: Text("🐳", style: TextStyle(fontSize: 48)),
                ),
              ),
              const SizedBox(height: 16),

              // Name
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Nodirbek",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: AppConstants.bgPrimary,
                      size: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              // Phone
              const Text(
                "+998992379927",
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),
              const SizedBox(height: 32),

              // Group 1: Discounts and Payments
              _buildMenuGroup([
                _buildMenuItem(
                  icon: Icons.percent_rounded,
                  title: 'Chegirma va hadyalar',
                  subtitle: 'Promokod kiritish',
                ),
                _buildMenuItem(
                  icon: Icons.credit_card_rounded,
                  title: 'To\'lov usullari',
                  subtitle: 'Humo \u2022\u2022\u2022\u2022 5402',
                  trailingWidget: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      "HUMO",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 16),

              // Group 2: Favorites, Orders, Addresses, Support
              _buildMenuGroup([
                _buildMenuItem(
                  icon: Icons.favorite_rounded,
                  title: 'Saralanganlar',
                ),
                _buildMenuItem(
                  icon: Icons.receipt_long_rounded,
                  title: 'Buyurtmalar',
                ),
                _buildMenuItem(
                  icon: Icons.location_on_rounded,
                  title: 'Manzillar',
                ),
                _buildMenuItem(
                  icon: Icons.headset_mic_rounded,
                  title: 'Yordam xizmati',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SafetyScreen(),
                      ),
                    );
                  },
                ),
              ]),
              const SizedBox(height: 16),

              // Group 3: Business Account
              _buildMenuGroup([
                _buildMenuItem(
                  icon: Icons.business_center_rounded,
                  title: 'Biznes-hisob',
                ),
              ]),
              const SizedBox(height: 16),

              // Group 4: Settings and Info
              _buildMenuGroup([
                _buildMenuItem(
                  icon: Icons.settings_rounded,
                  title: 'Sozlamalar',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsScreen(),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.info_outline_rounded,
                  title: 'Axborot',
                ),
              ]),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF28283A), // Light card color like screenshot
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailingWidget,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Icon(
                icon,
                color: const Color(0xFF28283A), // Dark icon on white
                size: 18,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            trailingWidget ?? const SizedBox.shrink(),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white54,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
