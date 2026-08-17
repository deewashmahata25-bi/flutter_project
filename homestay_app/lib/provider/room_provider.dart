import 'package:flutter/material.dart';
import 'package:my_app/model/room_model.dart';

class RoomProvider extends ChangeNotifier {
  final List<RoomModel> _rooms = [
    RoomModel(id: 1, categoryId: 1, title: 'Himalayan View Room', description: 'Bright private room with a balcony, warm bedding and peaceful mountain views.', price: 2800, image: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&q=80&w=900', roomType: 'Deluxe', features: 'Mountain View, Balcony, Wi-Fi'),
    RoomModel(id: 2, categoryId: 1, title: 'Traditional Nepali Room', description: 'Comfortable room decorated with local patterns and traditional homestay character.', price: 2600, image: 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&q=80&w=900', roomType: 'Standard', features: 'Wi-Fi, Breakfast, Private Bathroom'),
    RoomModel(id: 3, categoryId: 1, title: 'Garden View Room', description: 'Quiet room opening toward the garden, ideal for couples and solo travellers.', price: 3000, image: 'https://images.unsplash.com/photo-1505692952047-1a78307da8f2?auto=format&fit=crop&q=80&w=900', roomType: 'Standard', features: 'Garden View, Wi-Fi, Breakfast'),
    RoomModel(id: 4, categoryId: 1, title: 'Family Homestay Room', description: 'Spacious family room with two beds and extra space for a comfortable stay.', price: 3800, image: 'https://images.unsplash.com/photo-1611892440504-42a792e24d32?auto=format&fit=crop&q=80&w=900', roomType: 'Family', features: '2 Beds, Wi-Fi, Private Bathroom'),
    RoomModel(id: 5, categoryId: 1, title: 'Deluxe Valley Room', description: 'Modern comfortable room with a wide window overlooking the valley.', price: 4200, image: 'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&q=80&w=900', roomType: 'Deluxe', features: 'Valley View, Balcony, Wi-Fi'),
    RoomModel(id: 6, categoryId: 1, title: 'Cozy Twin Room', description: 'Two comfortable single beds with natural light and a relaxing atmosphere.', price: 3200, image: 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&q=80&w=900', roomType: 'Twin', features: '2 Single Beds, Wi-Fi, Breakfast'),
    RoomModel(id: 7, categoryId: 1, title: 'Premium Balcony Room', description: 'Premium homestay room with private balcony seating and a beautiful sunrise view.', price: 4800, image: 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?auto=format&fit=crop&q=80&w=900', roomType: 'Premium', features: 'Balcony, Mountain View, Wi-Fi'),
  ];

  List<RoomModel> get visibleRooms => List.unmodifiable(_rooms.where((room) => !room.isClosed));
  List<RoomModel> get bookedRooms => List.unmodifiable(_rooms.where((room) => room.isBooked));

  List<RoomModel> getRoomsByCategory(int categoryId) => List.unmodifiable(
    _rooms.where((room) => room.categoryId == categoryId && !room.isClosed),
  );

  void addRoom({
    required int categoryId,
    required String title,
    required String description,
    required int price,
    String image = '',
    String roomType = 'Standard',
    String features = '',
  }) {
    final newId = _rooms.isEmpty
        ? 1
        : _rooms.map((room) => room.id).reduce((a, b) => a > b ? a : b) + 1;

    _rooms.add(
      RoomModel(
        id: newId,
        categoryId: categoryId,
        title: title,
        description: description,
        price: price,
        image: image,
        roomType: roomType,
        features: features,
      ),
    );
    notifyListeners();
  }

  void bookRoom(int id) {
    _rooms.firstWhere((room) => room.id == id).isBooked = true;
    notifyListeners();
  }

  void unbookRoom(int id) {
    _rooms.firstWhere((room) => room.id == id).isBooked = false;
    notifyListeners();
  }

  void deleteRoom(int id) {
    _rooms.removeWhere((room) => room.id == id);
    notifyListeners();
  }

  void editRoom(
    int id, {
    String? title,
    int? price,
    String? description,
    String? roomType,
    String? features,
    String? image,
  }) {
    final room = _rooms.firstWhere((room) => room.id == id);
    if (title != null && title.trim().isNotEmpty) room.title = title.trim();
    if (price != null) room.price = price;
    if (description != null && description.trim().isNotEmpty) {
      room.description = description.trim();
    }
    if (roomType != null && roomType.trim().isNotEmpty) room.roomType = roomType.trim();
    if (features != null) room.features = features.trim();
    if (image != null && image.trim().isNotEmpty) room.image = image.trim();
    notifyListeners();
  }
}
