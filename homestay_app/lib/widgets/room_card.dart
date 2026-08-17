import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/room_model.dart';
import '../provider/room_provider.dart';
import 'room_bottom_sheet.dart';
import 'bottom_popup.dart';

class RoomCard extends StatelessWidget {
  final RoomModel room;

  const RoomCard({super.key, required this.room});

  void _editRoom(BuildContext context) {
    final titleController = TextEditingController(text: room.title);
    final priceController = TextEditingController(text: room.price.toString());
    final descController = TextEditingController(text: room.description);

    showBottomPopup(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Edit room',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: 'Room name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: priceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Price / night'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: descController,
            decoration: const InputDecoration(labelText: 'Description'),
            maxLines: 2,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                context.read<RoomProvider>().editRoom(
                  room.id,
                  title: titleController.text,
                  price: int.tryParse(priceController.text),
                  description: descController.text,
                );
                Navigator.pop(context);
              },
              child: const Text('Save changes'),
            ),
          ),
        ],
      ),
    );
  }


  Future<void> _deleteRoom(BuildContext context) async {
    final confirmed = await showBottomConfirm(
      context,
      title: 'Delete room?',
      message:
          '"${room.title}" will be permanently removed. This cannot be undone.',
      confirmLabel: 'Delete',
      confirmColor: Colors.red,
    );
    if (confirmed == true && context.mounted) {
      context.read<RoomProvider>().deleteRoom(room.id);
    }
  }

  void _bookRoom(BuildContext context) {
    if (room.isBooked) {
      context.read<RoomProvider>().unbookRoom(room.id);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${room.title} booking cancelled')));
    } else {
      context.read<RoomProvider>().bookRoom(room.id);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${room.title} booked!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => RoomBottomSheet.show(context, room),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(18),
                    ),
                    child: room.image.startsWith('/') || room.image.contains('\\')
                        ? Image.file(File(room.image), fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Container(color: const Color(0xFFF1F3F5), alignment: Alignment.center, child: const Icon(Icons.image_not_supported_outlined, color: Colors.black38)))
                        : Image.network(
                      room.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: const Color(0xFFF1F3F5),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.black38,
                        ),
                      ),
                    ),
                  ),
                  if (room.isBooked)
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(18),
                      ),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                        child: Container(
                          color: Colors.black.withValues(alpha: 0.45),
                          alignment: Alignment.center,
                          child: const Text(
                            'BOOKED',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    room.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rs. ${room.price} / night',
                    style: const TextStyle(
                      color: Color(0xFF8B5E34),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _RoomActionButton(
                        icon: Icons.edit_outlined,
                        color: const Color(0xFF8B5E34),
                        onTap: () => _editRoom(context),
                      ),
                      const SizedBox(width: 6),
                      _RoomActionButton(
                        icon: room.isBooked
                            ? Icons.event_busy_outlined
                            : Icons.event_available_outlined,
                        color: const Color(0xFF8B5E34),
                        onTap: () => _bookRoom(context),
                      ),
                      const SizedBox(width: 6),
                      _RoomActionButton(
                        icon: Icons.delete_outline,
                        color: Colors.red,
                        onTap: () => _deleteRoom(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoomActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _RoomActionButton({
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onTap == null;
    return Expanded(
      child: Material(
        color: disabled ? Colors.grey.shade200 : color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          borderRadius: BorderRadius.circular(9),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Icon(icon, size: 16, color: disabled ? Colors.grey : color),
          ),
        ),
      ),
    );
  }
}
