import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/food_provider.dart';
import '../widgets/top_search_bar.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    final foods = provider.foodList
        .where((food) => food.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      appBar: TopSearchBar(
        hint: 'Search food list...',
        onChanged: (value) => setState(() => query = value),
      ),
      body: foods.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(color: Color(0xFFE9DED2), shape: BoxShape.circle),
                      child: const Icon(Icons.restaurant_menu, size: 44, color: Color(0xFF8B5E34)),
                    ),
                    const SizedBox(height: 20),
                    const Text('Your food list is empty', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    Text(
                      'Go to Menu and tap Add to Food List on anything you want to order.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600, height: 1.45),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Row(
                    children: [
                      const Text('Food List', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                      const Spacer(),
                      Text('${provider.foodListCount} items', style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
                    itemCount: foods.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final food = foods[index];
                      final quantity = provider.quantityFor(food.id);
                      return Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 5)),
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.network(
                                food.image,
                                width: 78,
                                height: 78,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 78,
                                  height: 78,
                                  color: const Color(0xFFE9DED2),
                                  child: const Icon(Icons.restaurant, color: Color(0xFF8B5E34)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(food.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                                  const SizedBox(height: 4),
                                  Text(food.category, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                                  const SizedBox(height: 6),
                                  Text('Rs. ${food.price * quantity}', style: const TextStyle(color: Color(0xFF8B5E34), fontWeight: FontWeight.w900)),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    _QuantityButton(
                                      icon: Icons.remove,
                                      onTap: () => provider.decreaseQuantity(food.id),
                                    ),
                                    SizedBox(width: 34, child: Center(child: Text('$quantity', style: const TextStyle(fontWeight: FontWeight.w800)))),
                                    _QuantityButton(
                                      icon: Icons.add,
                                      onTap: () => provider.increaseQuantity(food.id),
                                    ),
                                  ],
                                ),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  onPressed: () => provider.removeFromFoodList(food.id),
                                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 15, offset: const Offset(0, -5))],
                  ),
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Estimated total', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                              const SizedBox(height: 3),
                              Text('Rs. ${provider.foodListTotal.toStringAsFixed(0)}', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: Color(0xFF8B5E34))),
                            ],
                          ),
                        ),
                        FilledButton(
                          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Food order is ready for checkout'), behavior: SnackBarBehavior.floating),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF8B5E34),
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          child: const Text('Continue'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFE9DED2),
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: SizedBox(width: 30, height: 30, child: Icon(icon, size: 16, color: const Color(0xFF8B5E34))),
      ),
    );
  }
}
