import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/room_provider.dart';
import '../widgets/room_card.dart';
import '../widgets/top_search_bar.dart';
import 'new_room_screen.dart';

class RoomListScreen extends StatefulWidget {
  const RoomListScreen({super.key});

  @override
  State<RoomListScreen> createState() => _RoomListScreenState();
}

class _RoomListScreenState extends State<RoomListScreen> {
  String query = '';

  void _openAddRoom() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const NewRoomScreen(categoryId: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rooms = context.watch<RoomProvider>().visibleRooms.where((room) {
      return room.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      appBar: TopSearchBar(
        hint: 'Search homestay rooms...',
        onChanged: (value) => setState(() => query = value),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddRoom,
        backgroundColor: const Color(0xFF8B5E34),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Add Room',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(
                'Stay with us',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 3, 16, 14),
              child: Text(
                'Choose a comfortable room and experience local Nepali hospitality.',
                style: TextStyle(color: Colors.grey, height: 1.35),
              ),
            ),
          ),
          if (rooms.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text('No rooms available. Tap + Add Room to create one.'),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => RoomCard(room: rooms[index]),
                  childCount: rooms.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 410,
                  crossAxisSpacing: 13,
                  mainAxisSpacing: 13,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
