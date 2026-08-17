import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../provider/food_provider.dart';
import '../widgets/top_search_bar.dart';

class NewFoodScreen extends StatefulWidget {
  const NewFoodScreen({super.key});

  @override
  State<NewFoodScreen> createState() => _NewFoodScreenState();
}

class _NewFoodScreenState extends State<NewFoodScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _category = 'Breakfast';
  String? _imagePath;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (image != null) setState(() => _imagePath = image.path);
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      context.read<FoodProvider>().addFood(
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        price: int.parse(_priceController.text.trim()),
        image: _imagePath ?? '',
        category: _category,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Food added successfully')));
      Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      appBar: const TopSearchBar(hint: 'Add food'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Food', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF3D3026))),
              const SizedBox(height: 5),
              Text('Add a homemade dish to your menu.', style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 20),
              _ImagePickerBox(path: _imagePath, label: 'Food Image', onTap: _pickImage),
              const SizedBox(height: 18),
              _field(_nameController, 'Food Name', 'e.g. Sel Roti'),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _category,
                decoration: _decoration('Category'),
                items: const ['Breakfast', 'Lunch', 'Dinner', 'Drinks'].map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
                onChanged: (value) => setState(() => _category = value ?? 'Breakfast'),
              ),
              const SizedBox(height: 14),
              _field(_priceController, 'Price', 'e.g. 350', number: true),
              const SizedBox(height: 14),
              _field(_descriptionController, 'Description', 'Describe the food', maxLines: 4),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isSubmitting ? null : _submitForm,
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF8B5E34), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  child: _isSubmitting ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Add Food'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _decoration(String label) => InputDecoration(labelText: label, filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none));

  Widget _field(TextEditingController controller, String label, String hint, {bool number = false, int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      keyboardType: number ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      decoration: _decoration(label).copyWith(hintText: hint),
      validator: (value) {
        if (value == null || value.trim().isEmpty) return 'Please enter $label';
        if (number && int.tryParse(value.trim()) == null) return 'Enter a valid price';
        return null;
      },
    );
  }
}

class _ImagePickerBox extends StatelessWidget {
  final String? path;
  final String label;
  final VoidCallback onTap;
  const _ImagePickerBox({required this.path, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 190,
        width: double.infinity,
        decoration: BoxDecoration(color: const Color(0xFFE9DED2), borderRadius: BorderRadius.circular(20)),
        clipBehavior: Clip.antiAlias,
        child: path == null
            ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_photo_alternate_outlined, size: 48, color: Color(0xFF8B5E34)), SizedBox(height: 8), Text('Choose image from gallery', style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF5B4635)))])
            : Stack(fit: StackFit.expand, children: [Image.file(File(path!), fit: BoxFit.cover), Positioned(bottom: 10, right: 10, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)), child: const Text('Change image', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700))))]),
      ),
    );
  }
}
