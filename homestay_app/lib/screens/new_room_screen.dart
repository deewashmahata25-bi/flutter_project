import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../provider/room_provider.dart';

class NewRoomScreen extends StatefulWidget {
  final int categoryId;

  const NewRoomScreen({super.key, this.categoryId = 1});

  @override
  State<NewRoomScreen> createState() => _NewRoomScreenState();
}

class _NewRoomScreenState extends State<NewRoomScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _featuresController = TextEditingController();

  String _roomType = 'Standard';
  String? _imagePath;
  bool _isSubmitting = false;

  final List<String> _roomTypes = const [
    'Standard',
    'Deluxe',
    'Family',
    'Twin',
    'Premium',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _featuresController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image != null && mounted) {
      setState(() => _imagePath = image.path);
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      context.read<RoomProvider>().addRoom(
        categoryId: widget.categoryId,
        title: _nameController.text.trim(),
        price: int.parse(_priceController.text.trim()),
        description: _descriptionController.text.trim(),
        roomType: _roomType,
        features: _featuresController.text.trim(),
        image: _imagePath ?? '',
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Room saved successfully!')),
      );
      Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  InputDecoration _decoration(String label, {String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF8B5E34), width: 1.5),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    String hint, {
    bool number = false,
    int maxLines = 1,
    bool required = true,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: number ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      decoration: _decoration(label, hint: hint),
      validator: (value) {
        if (required && (value == null || value.trim().isEmpty)) {
          return 'Please enter $label';
        }
        if (number && value != null && int.tryParse(value.trim()) == null) {
          return 'Enter a valid price';
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      appBar: AppBar(
        title: const Text('Add Room'),
        backgroundColor: const Color(0xFFF8F5EF),
        foregroundColor: const Color(0xFF3D3026),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add New Room',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF3D3026),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Add a room with its price, type, features and photo.',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 20),

              _ImagePickerBox(
                path: _imagePath,
                onTap: _pickImage,
              ),

              const SizedBox(height: 18),
              _field(
                _nameController,
                'Room name',
                'e.g. Himalayan Deluxe Room',
              ),
              const SizedBox(height: 14),
              _field(
                _priceController,
                'Price per night',
                'e.g. 2500',
                number: true,
              ),
              const SizedBox(height: 14),

              DropdownButtonFormField<String>(
                initialValue: _roomType,
                decoration: _decoration('Room type'),
                items: _roomTypes
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _roomType = value);
                },
              ),

              const SizedBox(height: 14),
              _field(
                _featuresController,
                'Features',
                'e.g. Wi-Fi, Balcony, Mountain View',
                required: false,
                maxLines: 2,
              ),
              const SizedBox(height: 14),
              _field(
                _descriptionController,
                'Description',
                'Describe the room and its amenities',
                maxLines: 4,
              ),
              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _isSubmitting ? null : _submitForm,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(_isSubmitting ? 'Saving...' : 'Save Room'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF8B5E34),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImagePickerBox extends StatelessWidget {
  final String? path;
  final VoidCallback onTap;

  const _ImagePickerBox({
    required this.path,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 190,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFE9DED2),
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
        child: path == null
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 48,
                    color: Color(0xFF8B5E34),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Choose Image',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF5B4635),
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Open gallery to select a room photo',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(File(path!), fit: BoxFit.cover),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Change image',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
