import 'package:flutter/material.dart';
import 'package:my_app/model/food_model.dart';

class FoodProvider extends ChangeNotifier {
  final List<FoodModel> _foods = [
    FoodModel(id: 1, name: 'Sel Roti', description: 'Traditional homemade rice flour ring bread, crispy outside and soft inside.', price: 80, category: 'Breakfast', image: 'https://images.unsplash.com/photo-1601050690117-94f5f6fa8bd7?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 2, name: 'Aloo Tarkari', description: 'Warm spiced potato curry served with fresh sel roti.', price: 160, category: 'Breakfast', image: 'https://images.unsplash.com/photo-1585937421612-70a19fb6da4f?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 3, name: 'Chiura & Tarkari', description: 'Beaten rice served with seasonal Nepali vegetable curry.', price: 180, category: 'Breakfast', image: 'https://images.unsplash.com/photo-1515003197210-e0cd71810b5f?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 4, name: 'Anda Tarkari', description: 'Egg curry cooked with onion, tomato and Nepali spices.', price: 220, category: 'Breakfast', image: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 5, name: 'Puri Tarkari', description: 'Fluffy deep-fried puri with a comforting potato curry.', price: 180, category: 'Breakfast', image: 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 6, name: 'Tibetan Bread', description: 'Fresh pan-fried bread with a lightly crisp crust.', price: 150, category: 'Breakfast', image: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 7, name: 'Breakfast Pancake', description: 'Soft homemade pancake served with honey and seasonal fruit.', price: 200, category: 'Breakfast', image: 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 8, name: 'Dal Bhat Tarkari', description: 'Classic Nepali meal with rice, lentils, vegetables, pickle and greens.', price: 350, category: 'Lunch', image: 'https://images.unsplash.com/photo-1601050690117-94f5f6fa8bd7?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 9, name: 'Chicken Dal Bhat', description: 'Rice, lentils, chicken curry, vegetables, greens and homemade pickle.', price: 480, category: 'Lunch', image: 'https://images.unsplash.com/photo-1585937421612-70a19fb6da4f?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 10, name: 'Thakali Khana Set', description: 'Traditional Thakali-style rice, dal, curry, greens and achar.', price: 550, category: 'Lunch', image: 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 11, name: 'Dhido Tarkari', description: 'Nutritious millet and buckwheat dhido served with seasonal curry.', price: 400, category: 'Lunch', image: 'https://images.unsplash.com/photo-1547592180-85f173990554?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 12, name: 'Vegetable Thali', description: 'A generous vegetarian plate with rice, dal, curry and achar.', price: 330, category: 'Lunch', image: 'https://images.unsplash.com/photo-1515003197210-e0cd71810b5f?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 13, name: 'Gundruk Bhaat', description: 'Fermented leafy greens with rice and a spicy homemade pickle.', price: 320, category: 'Lunch', image: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 14, name: 'Momo Platter', description: 'Steamed homemade dumplings served with spicy tomato achar.', price: 300, category: 'Lunch', image: 'https://images.unsplash.com/photo-1496116218417-1a781b1c416c?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 15, name: 'Nepali Dinner Set', description: 'Rice, dal, seasonal vegetables, greens, curry and homemade achar.', price: 350, category: 'Dinner', image: 'https://images.unsplash.com/photo-1547592180-85f173990554?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 16, name: 'Chicken Curry Set', description: 'Tender chicken curry with rice and traditional side dishes.', price: 450, category: 'Dinner', image: 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 17, name: 'Vegetable Curry Set', description: 'Fresh seasonal vegetables cooked with aromatic Nepali spices.', price: 300, category: 'Dinner', image: 'https://images.unsplash.com/photo-1601050690117-94f5f6fa8bd7?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 18, name: 'Momo Dinner', description: 'Handmade steamed momos with tomato-sesame chutney.', price: 280, category: 'Dinner', image: 'https://images.unsplash.com/photo-1496116218417-1a781b1c416c?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 19, name: 'Chowmein', description: 'Homestyle stir-fried noodles with vegetables and Nepali spices.', price: 260, category: 'Dinner', image: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 20, name: 'Gundruk Soup', description: 'Warm fermented leafy green soup, perfect for a cool mountain evening.', price: 220, category: 'Dinner', image: 'https://images.unsplash.com/photo-1547592180-85f173990554?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 21, name: 'Aloo Tama', description: 'Traditional bamboo shoot and potato curry with a tangy flavor.', price: 280, category: 'Dinner', image: 'https://images.unsplash.com/photo-1585937421612-70a19fb6da4f?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 22, name: 'Nepali Milk Tea', description: 'Creamy black tea prepared with milk and warming spices.', price: 90, category: 'Drinks', image: 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 23, name: 'Masala Tea', description: 'Aromatic tea infused with cardamom, cinnamon and ginger.', price: 100, category: 'Drinks', image: 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 24, name: 'Black Tea', description: 'Simple fragrant tea made from quality local tea leaves.', price: 70, category: 'Drinks', image: 'https://images.unsplash.com/photo-1597318181409-cf64d0e5d8a5?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 25, name: 'Nepali Coffee', description: 'Freshly brewed coffee made from locally grown Himalayan beans.', price: 140, category: 'Drinks', image: 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 26, name: 'Lemon Tea', description: 'Refreshing hot tea with fresh lemon and a little honey.', price: 90, category: 'Drinks', image: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 27, name: 'Sweet Lassi', description: 'Chilled creamy yogurt drink lightly sweetened and refreshing.', price: 150, category: 'Drinks', image: 'https://images.unsplash.com/photo-1577805947697-89e18249d767?auto=format&fit=crop&q=80&w=800'),
    FoodModel(id: 28, name: 'Fresh Lemon Water', description: 'Cool fresh lemon drink with mint and a touch of honey.', price: 100, category: 'Drinks', image: 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&q=80&w=800'),
  ];
  final Map<int, int> _foodList = {};

  List<FoodModel> get foods => List.unmodifiable(_foods);
  List<FoodModel> get foodList => List.unmodifiable(_foods.where((food) => _foodList.containsKey(food.id)));

  int quantityFor(int id) => _foodList[id] ?? 0;

  int get foodListCount => _foodList.values.fold(0, (sum, value) => sum + value);

  double get foodListTotal => _foods.where((food) => _foodList.containsKey(food.id)).fold(0, (sum, food) => sum + food.price * (_foodList[food.id] ?? 0));

  bool isAdded(int id) => _foodList.containsKey(id);

  void addToFoodList(FoodModel food) {
    _foodList[food.id] = (_foodList[food.id] ?? 0) + 1;
    notifyListeners();
  }

  void increaseQuantity(int id) {
    _foodList[id] = (_foodList[id] ?? 0) + 1;
    notifyListeners();
  }

  void decreaseQuantity(int id) {
    final quantity = _foodList[id] ?? 0;
    if (quantity <= 1) {
      _foodList.remove(id);
    } else {
      _foodList[id] = quantity - 1;
    }
    notifyListeners();
  }

  void removeFromFoodList(int id) {
    _foodList.remove(id);
    notifyListeners();
  }

  void addFood({required String name, required String description, required int price, String image = 'https://images.unsplash.com/photo-1515003197210-e0cd71810b5f?auto=format&fit=crop&q=80&w=800', String category = 'Other'}) {
    _foods.add(FoodModel(id: DateTime.now().millisecondsSinceEpoch, name: name, description: description, price: price, image: image, category: category));
    notifyListeners();
  }

  void editFood(int id, {String? name, String? description, int? price, String? category, String? image}) {
    final food = _foods.firstWhere((item) => item.id == id);
    if (name != null && name.trim().isNotEmpty) food.name = name.trim();
    if (description != null && description.trim().isNotEmpty) food.description = description.trim();
    if (price != null && price > 0) food.price = price;
    if (category != null && category.trim().isNotEmpty) food.category = category.trim();
    if (image != null && image.trim().isNotEmpty) food.image = image.trim();
    notifyListeners();
  }

  void removeFood(int id) {
    _foods.removeWhere((food) => food.id == id);
    _foodList.remove(id);
    notifyListeners();
  }
}
