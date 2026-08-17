import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/room_provider.dart';
import '../widgets/room_card.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final bookedRooms = context.watch<RoomProvider>().bookedRooms.where((room) => room.title.toLowerCase().contains(query.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      appBar: AppBar(
        title: const Text('Bookings'),
        backgroundColor: const Color(0xFFF8F5EF),
        foregroundColor: const Color(0xFF3D3026),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(66),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Container(
              height: 44,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE5D8CB))),
              child: TextField(
                onChanged: (value) => setState(() => query = value),
                decoration: const InputDecoration(
                  hintText: 'Search booked rooms...',
                  prefixIcon: Icon(Icons.search, color: Color(0xFF8B5E34)),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: bookedRooms.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 94, height: 94, decoration: const BoxDecoration(color: Color(0xFFE9DED2), shape: BoxShape.circle), child: const Icon(Icons.hotel_outlined, size: 44, color: Color(0xFF8B5E34))),
                    const SizedBox(height: 18),
                    const Text('No room bookings yet', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: Color(0xFF3D3026))),
                    const SizedBox(height: 8),
                    Text('Book a room from the Rooms section and your stay will appear here.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade600, height: 1.45)),
                  ],
                ),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 30),
              itemCount: bookedRooms.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisExtent: 410, crossAxisSpacing: 13, mainAxisSpacing: 13),
              itemBuilder: (context, index) => RoomCard(room: bookedRooms[index]),
            ),
    );
  }
}
