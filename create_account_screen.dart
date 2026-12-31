import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../utils/app_theme.dart';
import '../../utils/navigation.dart';
import '../../widgets/primary_button.dart';
import '../home/home_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;
    if (name.length < 2) {
      _show('Enter your full name.');
      return;
    }
    if (!RegExp(r'^\+?[0-9]{10,15}$').hasMatch(phone)) {
      _show('Enter a valid phone number (10–15 digits).');
      return;
    }
    if (password.length < 6) {
      _show('Password must contain at least 6 characters.');
      return;
    }
    if (password != _confirmController.text) {
      _show('Passwords do not match.');
      return;
    }
    await AppState.saveUser(name: name.trim(), phone: phone);
    if (!mounted) return;
    replace(context, const HomeScreen());
  }

  void _show(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Create Account')),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(Icons.favorite, color: purple, size: 42),
                const Text('Tabibak', style: TextStyle(color: purple, fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Join Tabibak for better health'),
                const SizedBox(height: 28),
                TextField(controller: _nameController, textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(hintText: 'Enter your full name', prefixIcon: Icon(Icons.person_outline))),
                const SizedBox(height: 12),
                TextField(controller: _phoneController, keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(hintText: 'Enter your phone number', prefixIcon: Icon(Icons.phone))),
                const SizedBox(height: 12),
                TextField(controller: _passwordController, obscureText: _obscure,
                  decoration: InputDecoration(hintText: 'Create a password', prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(onPressed: () => setState(() => _obscure = !_obscure), icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off)))),
                const SizedBox(height: 12),
                TextField(controller: _confirmController, obscureText: _obscure,
                  decoration: const InputDecoration(hintText: 'Confirm password', prefixIcon: Icon(Icons.lock_reset))),
                const SizedBox(height: 20),
                PrimaryButton('Sign Up', onTap: _signUp),
                const SizedBox(height: 14),
                const Text('Demo profile only. A secure backend is required for real accounts.',
                  textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 11)),
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Already have an account? Login')),
              ],
            ),
          ),
        ),
      );
}
