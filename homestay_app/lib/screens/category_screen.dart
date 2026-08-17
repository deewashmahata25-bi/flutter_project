import 'package:flutter/material.dart';
import 'room_list_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      appBar: AppBar(
        title: const Text('Rooms'),
        backgroundColor: const Color(0xFFF8F5EF),
        foregroundColor: const Color(0xFF3D3026),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF7B4B27), Color(0xFFB9824F)],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.hotel_rounded, color: Colors.white, size: 34),
                  SizedBox(height: 16),
                  Text('Find your stay', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
                  SizedBox(height: 7),
                  Text('Choose a comfortable room and enjoy warm Nepali hospitality.', style: TextStyle(color: Colors.white70, height: 1.4)),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('Homestay Rooms', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF3D3026))),
            const SizedBox(height: 8),
            Text('Private, cozy spaces for couples, families and travellers.', style: TextStyle(color: Colors.grey.shade600, height: 1.4)),
            const SizedBox(height: 18),
            _RoomFeature(icon: Icons.landscape_outlined, title: 'Mountain Views', text: 'Wake up to beautiful local scenery.'),
            const SizedBox(height: 12),
            _RoomFeature(icon: Icons.bed_outlined, title: 'Comfortable Stay', text: 'Clean beds and relaxing homestay spaces.'),
            const SizedBox(height: 12),
            _RoomFeature(icon: Icons.family_restroom_outlined, title: 'Family Friendly', text: 'Rooms suitable for couples and families.'),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RoomListScreen())),
                icon: const Icon(Icons.search_rounded),
                label: const Text('Explore Rooms'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5E34),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoomFeature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _RoomFeature({required this.icon, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE5D8CB))),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(color: Color(0xFFE9DED2), shape: BoxShape.circle),
            child: Icon(icon, color: const Color(0xFF8B5E34)),
          ),
          const SizedBox(width: 13),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF3D3026))), const SizedBox(height: 4), Text(text, style: TextStyle(color: Colors.grey.shade600, height: 1.3))])),
        ],
      ),
    );
  }
}
