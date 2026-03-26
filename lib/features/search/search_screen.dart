import 'package:flutter/material.dart';

/// Modern Dark Theme Search Screen
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E), // Dark yandex background
      body: SafeArea(
        child: Column(
          children: [
            // Search Input Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: const Color(0xFF1C1C1E),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2A2C),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.white54, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        autofocus: true,
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                        decoration: const InputDecoration(
                          hintText: "Uy",
                          hintStyle: TextStyle(color: Colors.white54),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Your Location Row
            ListTile(
              leading: const Icon(Icons.near_me, color: Colors.white, size: 24),
              title: const Text("Sizning joylashuvingiz", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: const Text("GPS orqali aniqlaymiz", style: TextStyle(color: Colors.white54, fontSize: 13)),
              onTap: () {},
            ),
            const Divider(color: Colors.white12, height: 1),
            
            // List of Places
            Expanded(
              child: ListView(
                children: [
                  _buildYandexListItem(
                    Icons.home_filled, Colors.white,
                    "Uy", "Munojot ko'chasi, 2A", "", isHome: true
                  ),
                  _buildYandexListItem(
                    Icons.add, Colors.white,
                    "Uy Shirin Uy", "Dorixona · Tojmahal 1 tor ko'chasi, 17/2", "690.9 m"
                  ),
                  _buildYandexListItem(
                    Icons.location_on, Colors.white54,
                    "Uy-joy majmuasi", "Turar-joy majmuasi · Termiz", "355.0 m"
                  ),
                  _buildYandexListItem(
                    Icons.location_on, Colors.white54,
                    "Santex uy", "Ulgurji santexnika · Abdulla Avloniy mahalla fuqarolar yig'ini, Alisher Navoiy ko'chasi, 21", "311.1 m"
                  ),
                  _buildYandexListItem(
                    Icons.location_on, Colors.white54,
                    "Mening uyim", "Uy ishchilari · Andijon viloyati, Oltinko'l tumani, Jalabek shaharchasi", "586.2 km"
                  ),
                  _buildYandexListItem(
                    Icons.restaurant, Colors.white54,
                    "Uyim", "Restoran · Toshkent, Chag'miniy 2-tor ko'chasi, 12", "480.1 km"
                  ),
                  _buildYandexListItem(
                    Icons.bed, Colors.white54,
                    "Ipak yo'li", "Mehmonxona · Alpomish mahalla fuqarolar yig'ini, Alisher Navoiy ko'chasi, 45Z", "1.2 km"
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildYandexListItem(IconData icon, Color iconColor, String title, String subtitle, String distance, {bool isHome = false}) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.startsWith("Uy"))
                    RichText(
                      text: TextSpan(
                        children: [
                          const TextSpan(text: "Uy", style: TextStyle(color: Color(0xFF539CFF), fontSize: 16, fontWeight: FontWeight.normal)),
                          TextSpan(text: title.substring(2), style: const TextStyle(color: Colors.white, fontSize: 16)),
                        ],
                      ),
                    )
                  else
                    Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
                    
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white54, fontSize: 13),
                    maxLines: 2, overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (distance.isNotEmpty) ...[
              const SizedBox(width: 12),
              Text(distance, style: const TextStyle(color: Colors.white54, fontSize: 13)),
            ],
          ],
        ),
      ),
    );
  }
}

