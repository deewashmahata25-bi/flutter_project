import 'package:flutter/material.dart';
import 'package:my_app/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 46,
              backgroundColor: const Color(0xFFE9DED2),
              backgroundImage:
                  (user?.avatar.isNotEmpty ?? false)
                      ? NetworkImage(user!.avatar)
                      : null,
              child: (user?.avatar.isEmpty ?? true)
                  ? const Icon(Icons.home_rounded, size: 42, color: Color(0xFF8B5E34))
                  : null,
            ),
            const SizedBox(height: 16),
            Text(
              (user?.name.trim().isNotEmpty ?? false) ? user!.name : 'Himalayan Guest',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              (user?.email.trim().isNotEmpty ?? false) ? user!.email : 'guest@himalayanstay.com',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            if (user != null) ...[
              const SizedBox(height: 4),
              Chip(label: Text(user.role)),
            ],
            const SizedBox(height: 32),
            OutlinedButton.icon(
              onPressed: () => context.read<AuthProvider>().logout(),
              icon: const Icon(Icons.logout),
              label: const Text('Log Out'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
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
