import 'package:flutter/material.dart';
import '../../core/app_constants.dart';

/// Sozlamalar (Settings) Screen — Yandex Go style
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _vibrationEnabled = true;
  bool _trafficEnabled = false;
  bool _doNotCall = false;
  bool _noPromo = false;
  bool _showLocation = false;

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
          'Sozlamalar',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // Mavzu va xarita section
            _buildSectionCard(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Text(
                    'Mavzu va xarita',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                _buildToggleItem(
                  title: 'Ochish paytida vibratsiya',
                  value: _vibrationEnabled,
                  onChanged: (v) => setState(() => _vibrationEnabled = v),
                ),
                _divider(),
                _buildToggleItem(
                  title: 'Xaritadagi tirbandliklar',
                  value: _trafficEnabled,
                  onChanged: (v) => setState(() => _trafficEnabled = v),
                ),
              ],
            ),
            const SizedBox(height: 2),

            // Ilova tili
            _buildSectionCard(
              children: [
                _buildNavigationItem(
                  title: 'Ilova tili',
                  subtitle: "O'zbekcha",
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 2),

            // Privacy section
            _buildSectionCard(
              children: [
                _buildToggleItem(
                  title: "Qo'ng'iroq qilinmasin",
                  subtitle:
                      'Haydovchidan jiddiy zaruratsiz telefon qilmasligini so\'raymiz.',
                  value: _doNotCall,
                  onChanged: (v) => setState(() => _doNotCall = v),
                ),
                _divider(),
                _buildToggleItem(
                  title: 'Promokodlarni olmaslik',
                  subtitle:
                      'Va aksiyalar haqidagi boshqa puch-bildirishnomalar',
                  value: _noPromo,
                  onChanged: (v) => setState(() => _noPromo = v),
                ),
                _divider(),
                _buildToggleItem(
                  title: "Qayerdaligimni haydovchiga ko'rsatish",
                  subtitle:
                      "Haydovchi taksiga o'tirguningizga qadar sizni xaritada ko'rib turadi",
                  value: _showLocation,
                  onChanged: (v) => setState(() => _showLocation = v),
                ),
              ],
            ),
            const SizedBox(height: 2),

            // Mystery item (arrow only)
            _buildSectionCard(
              children: [
                InkWell(
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white54,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Profildan chiqish
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: InkWell(
                onTap: () {
                  // Logout logic
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    'Profildan chiqish',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildToggleItem({
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 13,
                      height: 1.3,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.black,
            activeTrackColor: AppConstants.taxiYellow,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: const Color(0xFF3A3A3C),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItem({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white38, fontSize: 13),
                ),
              ],
            ),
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

  Widget _divider() {
    return Divider(
      height: 1,
      color: Colors.white.withValues(alpha: 0.06),
      indent: 20,
      endIndent: 20,
    );
  }
}
