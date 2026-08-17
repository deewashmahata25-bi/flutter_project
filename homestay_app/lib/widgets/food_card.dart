import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/food_model.dart';
import '../provider/food_provider.dart';

class FoodCard extends StatelessWidget {
  final FoodModel food;

  const FoodCard({super.key, required this.food});


  void _editFood(BuildContext context) {
    final name = TextEditingController(text: food.name);
    final price = TextEditingController(text: food.price.toString());
    final description = TextEditingController(text: food.description);
    String category = food.category;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            decoration: const BoxDecoration(color: Color(0xFFF8F5EF), borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                const Text('Edit Food', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                const SizedBox(height: 16),
                TextField(controller: name, decoration: const InputDecoration(labelText: 'Food name')),
                TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price')),
                TextField(controller: description, maxLines: 3, decoration: const InputDecoration(labelText: 'Description')),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(value: category, decoration: const InputDecoration(labelText: 'Category'), items: const ['Breakfast','Lunch','Dinner','Drinks'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setModalState(() => category = v ?? category)),
                const SizedBox(height: 18),
                SizedBox(width: double.infinity, child: FilledButton(onPressed: () { context.read<FoodProvider>().editFood(food.id, name: name.text, price: int.tryParse(price.text), description: description.text, category: category); Navigator.pop(sheetContext); }, style: FilledButton.styleFrom(backgroundColor: const Color(0xFF8B5E34), padding: const EdgeInsets.symmetric(vertical: 14)), child: const Text('Save Changes'))),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _deleteFood(BuildContext context) async {
    final confirmed = await showDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(title: const Text('Delete food?'), content: Text('${food.name} will be removed from the menu.'), actions: [TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(dialogContext, true), style: FilledButton.styleFrom(backgroundColor: Colors.red), child: const Text('Delete'))]));
    if (confirmed == true && context.mounted) context.read<FoodProvider>().removeFood(food.id);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    final added = provider.isAdded(food.id);
    final quantity = provider.quantityFor(food.id);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                  child: SizedBox.expand(
                    child: food.image.startsWith('/') || food.image.contains('\\')
                        ? Image.file(File(food.image), fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: const Color(0xFFF2F4F1), child: const Center(child: Icon(Icons.restaurant, size: 42))))
                        : Image.network(
                      food.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFFF2F4F1),
                        child: const Center(child: Icon(Icons.restaurant, size: 42)),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      food.category,
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Row(children: [
                    _MiniAction(icon: Icons.edit_outlined, onTap: () => _editFood(context)),
                    const SizedBox(width: 6),
                    _MiniAction(icon: Icons.delete_outline, color: Colors.red, onTap: () => _deleteFood(context)),
                  ]),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(13, 11, 13, 11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 5),
                  Expanded(
                    child: Text(
                      food.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11.5, height: 1.25, color: Colors.grey.shade600),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Rs. ${food.price}',
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Color(0xFF8B5E34)),
                        ),
                      ),
                      if (added)
                        Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B5E34),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () => context.read<FoodProvider>().decreaseQuantity(food.id),
                                icon: const Icon(Icons.remove, color: Colors.white, size: 15),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 30),
                              ),
                              Text('$quantity', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                              IconButton(
                                onPressed: () => context.read<FoodProvider>().increaseQuantity(food.id),
                                icon: const Icon(Icons.add, color: Colors.white, size: 15),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 30),
                              ),
                            ],
                          ),
                        )
                      else
                        SizedBox(
                          height: 34,
                          child: FilledButton.icon(
                            onPressed: () {
                              context.read<FoodProvider>().addToFoodList(food);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${food.name} added to food list'),
                                  behavior: SnackBarBehavior.floating,
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                            icon: const Icon(Icons.add, size: 15),
                            label: const Text('Add', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF8B5E34),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
                            ),
                          ),
                        ),
                    ],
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

class _MiniAction extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _MiniAction({required this.icon, required this.onTap, this.color = const Color(0xFF8B5E34)});
  @override
  Widget build(BuildContext context) => Material(color: Colors.white.withValues(alpha: 0.92), borderRadius: BorderRadius.circular(10), child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(10), child: Padding(padding: const EdgeInsets.all(7), child: Icon(icon, size: 16, color: color)));
}
