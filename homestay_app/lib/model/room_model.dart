class RoomModel {
  final int id;
  final int categoryId;
  String title;
  String description;
  int price;
  String image;
  String roomType;
  String features;
  bool isBooked;
  bool isClosed;

  RoomModel({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    this.roomType = 'Standard',
    this.features = '',
    this.isBooked = false,
    this.isClosed = false,
  });
}
