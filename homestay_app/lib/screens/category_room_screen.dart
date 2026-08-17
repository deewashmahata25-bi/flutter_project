import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/room_provider.dart';
import '../widgets/room_card.dart';
import '../widgets/top_search_bar.dart';
import 'new_room_screen.dart';

class CategoryRoomScreen extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const CategoryRoomScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<CategoryRoomScreen> createState() => _CategoryRoomScreenState();
}

class _CategoryRoomScreenState extends State<CategoryRoomScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final roomProvider = context.watch<RoomProvider>();
    final rooms = roomProvider
        .getRoomsByCategory(widget.categoryId)
        .where((r) => r.title.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: TopSearchBar(
        hint: 'Search rooms...',
        onChanged: (v) => setState(() => query = v),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => NewRoomScreen(categoryId: widget.categoryId),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Room'),
      ),
      body: rooms.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 92,
                      height: 92,
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B5E34).withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.king_bed_outlined,
                        size: 42,
                        color: Color(0xFF8B5E34),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'No rooms available',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Add rooms to ${widget.categoryName} category',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: rooms.length,
              itemBuilder: (context, index) => RoomCard(room: rooms[index]),
            ),
    );
  }
}
