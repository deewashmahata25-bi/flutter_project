import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/food_provider.dart';
import '../widgets/food_card.dart';
import '../widgets/top_search_bar.dart';
import 'new_food_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = '';
  String category = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'All', 'icon': Icons.restaurant_menu},
      {'name': 'Breakfast', 'icon': Icons.free_breakfast},
      {'name': 'Lunch', 'icon': Icons.rice_bowl},
      {'name': 'Dinner', 'icon': Icons.dinner_dining},
      {'name': 'Drinks', 'icon': Icons.local_cafe},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      appBar: TopSearchBar(
        hint: 'Search Nepali food...',
        onChanged: (value) => setState(() => query = value),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF8B5E34),
        foregroundColor: Colors.white,
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const NewFoodScreen()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Add Food'),
      ),
      body: Consumer<FoodProvider>(
        builder: (context, provider, child) {
          final foods = provider.foods.where((food) {
            final matchesSearch = food.name.toLowerCase().contains(query.toLowerCase());
            final matchesCategory = category == 'All' || food.category == category;
            return matchesSearch && matchesCategory;
          }).toList();

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF7B4B27), Color(0xFFB9824F)],
                      ),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('OUR HOMESTAY MENU', style: TextStyle(color: Colors.white70, fontSize: 12)),
                              SizedBox(height: 6),
                              Text('Authentic Nepali Flavours', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                              SizedBox(height: 7),
                              Text('Enjoy traditional meals prepared fresh with local ingredients and homestyle care.', style: TextStyle(color: Colors.white70, height: 1.3)),
                            ],
                          ),
                        ),
                        Container(
                          width: 74,
                          height: 74,
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), shape: BoxShape.circle),
                          child: const Icon(Icons.ramen_dining, color: Colors.white, size: 42),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 92,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final item = categories[index];
                      final name = item['name'] as String;
                      final icon = item['icon'] as IconData;
                      final selected = category == name;
                      return InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => setState(() => category = name),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: 82,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
                          decoration: BoxDecoration(
                            color: selected ? const Color(0xFF8B5E34) : Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: selected ? const Color(0xFF8B5E34) : Colors.black12,
                            ),
                            boxShadow: selected
                                ? [BoxShadow(color: const Color(0xFF8B5E34).withValues(alpha: 0.18), blurRadius: 10, offset: const Offset(0, 4))]
                                : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(icon, size: 25, color: selected ? Colors.white : const Color(0xFF8B5E34)),
                              const SizedBox(height: 5),
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: selected ? Colors.white : const Color(0xFF4B4037),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
                sliver: foods.isEmpty
                    ? const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(child: Text('No food found.')),
                      )
                    : SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => FoodCard(food: foods[index]),
                          childCount: foods.length,
                        ),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 345,
                          crossAxisSpacing: 13,
                          mainAxisSpacing: 13,
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
