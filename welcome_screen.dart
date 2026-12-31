import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../utils/app_theme.dart';
import '../../utils/navigation.dart';
import '../../widgets/primary_button.dart';
import '../home/home_screen.dart';
import 'create_account_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;
    if (!RegExp(r'^\+?[0-9]{10,15}$').hasMatch(phone)) {
      _message('Enter a valid phone number (10–15 digits).');
      return;
    }
    if (password.length < 6) {
      _message('Password must contain at least 6 characters.');
      return;
    }
    // This project has no authentication backend. Validate the form, then enter demo mode.
    if (AppState.currentUserPhone.isNotEmpty && AppState.currentUserPhone != phone) {
      _message('This phone does not match the locally saved demo profile.');
      return;
    }
    replace(context, const HomeScreen());
  }

  void _message(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height - 48),
              child: Column(
                children: [
                  const SizedBox(height: 35),
                  const Icon(Icons.favorite, color: purple, size: 45),
                  const Text('Tabibak', style: TextStyle(color: purple, fontSize: 27, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Welcome Back!', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: ink)),
                  const SizedBox(height: 6),
                  const Text('Sign in to continue', style: TextStyle(color: muted)),
                  const SizedBox(height: 30),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(hintText: 'Enter your phone number', prefixIcon: Icon(Icons.phone_android)),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      hintText: 'Enter your password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    onSubmitted: (_) => _login(),
                  ),
                  const SizedBox(height: 20),
                  PrimaryButton('Login', onTap: _login),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () => go(context, const CreateAccountScreen()),
                    child: const Text('Create new account'),
                  ),
                  const SizedBox(height: 28),
                  const Text('Demo application • No live authentication server connected',
                      textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 11)),
                  const SizedBox(height: 12),
                  const Text('Or continue with', style: TextStyle(color: muted)),
                  const SizedBox(height: 12),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _SocialIcon(Icons.g_mobiledata),
                      SizedBox(width: 14),
                      _SocialIcon(Icons.facebook),
                      SizedBox(width: 14),
                      _SocialIcon(Icons.apple),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  const _SocialIcon(this.icon);

  @override
  Widget build(BuildContext context) => Container(
        width: 42,
        height: 38,
        decoration: BoxDecoration(color: pale, borderRadius: BorderRadius.circular(9)),
        child: Icon(icon, color: purple),
      );
}
