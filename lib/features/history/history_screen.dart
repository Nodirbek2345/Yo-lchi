import 'package:flutter/material.dart';
import '../../core/app_constants.dart';

/// Modern Dark Theme History Screen
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trips = [
      _TripData("Chorsu → Sergeli", "Bugun, 08:30", "15,000", true, "Ekonomi"),
      _TripData("Olmazor → TTZ", "Kecha, 14:20", "12,000", true, "Standart"),
      _TripData("Yunusobod → Chilonzor", "20 mart, 19:45", "18,000", true, "Comfort"),
      _TripData("Mirobod → Sergeli", "19 mart, 11:00", "22,000", false, "Premium"),
      _TripData("Chorsu → Beruniy", "18 mart, 09:15", "10,000", true, "Ekonomi"),
    ];

    return Scaffold(
      backgroundColor: AppConstants.bgPrimary,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Padding(
              padding: EdgeInsets.all(AppConstants.padLg),
              child: Text(
                "Faoliyat",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppConstants.textWhite,
                  letterSpacing: -0.5,
                ),
              ),
            ),

            // Stats row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.padLg),
              child: Row(
                children: [
                  _buildStat("12", "Safar", Icons.route_rounded, AppConstants.taxiYellow),
                  const SizedBox(width: 12),
                  _buildStat("2.4M", "Sarflangan", Icons.payments_rounded, AppConstants.success),
                  const SizedBox(width: 12),
                  _buildStat("4.9", "Reyting", Icons.star_rounded, AppConstants.taxiOrange),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.padLg),
              child: Text("Barcha safarlar", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppConstants.textMuted)),
            ),
            const SizedBox(height: 16),

            // List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.padLg),
                itemCount: trips.length,
                itemBuilder: (context, index) {
                  final trip = trips[index];
                  return _buildTripCard(trip);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppConstants.bgCard,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          border: Border.all(color: color.withValues(alpha: 0.15)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(color: AppConstants.textWhite, fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(color: AppConstants.textLight, fontSize: 11, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildTripCard(_TripData trip) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppConstants.bgCard,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: trip.completed ? AppConstants.bgCardLight : AppConstants.error.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              trip.completed ? Icons.check_rounded : Icons.close_rounded,
              color: trip.completed ? AppConstants.success : AppConstants.error,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(trip.route, style: const TextStyle(color: AppConstants.textWhite, fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(trip.date, style: TextStyle(color: AppConstants.textLight, fontSize: 12)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppConstants.taxiYellow.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(trip.type, style: const TextStyle(color: AppConstants.taxiYellow, fontSize: 10, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text("${trip.price}\nso'm", textAlign: TextAlign.right, style: TextStyle(color: trip.completed ? AppConstants.textWhite : AppConstants.textMuted, fontSize: 14, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _TripData {
  final String route;
  final String date;
  final String price;
  final bool completed;
  final String type;

  _TripData(this.route, this.date, this.price, this.completed, this.type);
}
