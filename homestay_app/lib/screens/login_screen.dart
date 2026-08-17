import 'package:flutter/material.dart';
import 'package:my_app/common/custom_text_form_field.dart';
import 'package:my_app/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'admin@mail.com');
  final _passwordController = TextEditingController(text: '123456');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final success = await auth.login(_emailController.text.trim(), _passwordController.text);
    if (!success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(auth.errorMessage ?? 'Login failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().isLoading;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 88,
                      height: 88,
                      margin: const EdgeInsets.only(bottom: 18),
                      decoration: const BoxDecoration(color: Color(0xFFE9DED2), shape: BoxShape.circle),
                      child: const Icon(Icons.home_rounded, size: 44, color: Color(0xFF8B5E34)),
                    ),
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF7B4B27), Color(0xFFB9824F)],
                        ),
                      ),
                      child: const Column(
                        children: [
                          CircleAvatar(
                            radius: 34,
                            backgroundColor: Colors.white24,
                            child: Icon(Icons.home_work_rounded, color: Colors.white, size: 34),
                          ),
                          SizedBox(height: 14),
                          Text('Namaste!', style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w600)),
                          SizedBox(height: 4),
                          Text('Welcome Home', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                          SizedBox(height: 7),
                          Text('Sign in and discover authentic Nepali food, cozy rooms and a warm homestay experience.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, height: 1.4)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    const Text('Sign in to continue', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF3D3026))),
                    const SizedBox(height: 6),
                    Text('Your next homestay experience starts here.', style: TextStyle(color: Colors.grey.shade600)),
                    const SizedBox(height: 22),
                    CustomTextFormField(
                      icon: Icons.email_outlined,
                      hintText: 'Email address',
                      controller: _emailController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) return 'Email is required';
                        if (!value.contains('@')) return 'Enter a valid email';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    CustomTextFormField(
                      icon: Icons.lock_outline,
                      hintText: 'Password',
                      isPassword: true,
                      controller: _passwordController,
                      validator: (value) => value == null || value.isEmpty ? 'Password is required' : null,
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      height: 54,
                      child: FilledButton(
                        onPressed: isLoading ? null : _submit,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF8B5E34),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: isLoading
                            ? const SizedBox(height: 22, width: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                            : const Text('Sign In', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text('Simple stays. Homemade meals. Genuine Nepali hospitality.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade600, fontSize: 12, height: 1.4)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
