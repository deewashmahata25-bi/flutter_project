import 'package:flutter/material.dart';

/// Top bar used on every screen: ONLY a search field.
/// Right side is intentionally left empty (no icons/avatar).
class TopSearchBar extends StatelessWidget implements PreferredSizeWidget {
  final String hint;
  final ValueChanged<String>? onChanged;

  const TopSearchBar({
    super.key,
    this.hint = 'Search...',
    this.onChanged,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Container(
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFFF1F3F5),
          borderRadius: BorderRadius.circular(14),
        ),
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: const Icon(Icons.search, color: Color(0xFF8B5E34)),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ),
    );
  }
}
