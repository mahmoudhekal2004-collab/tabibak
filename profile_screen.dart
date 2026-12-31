import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../utils/app_theme.dart';
import '../../widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('My Profile')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Center(
              child: CircleAvatar(radius: 46, backgroundColor: pale,
                child: Icon(Icons.person, size: 48, color: purple)),
            ),
            const SizedBox(height: 14),
            Center(child: Text(AppState.currentUserName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
            const Center(child: Text('Patient account', style: TextStyle(color: muted))),
            const SizedBox(height: 28),
            const ListTile(leading: Icon(Icons.person_outline, color: purple),
              title: Text('Personal Information'), subtitle: Text('Local demo profile')),
            const Divider(),
            ListTile(leading: const Icon(Icons.phone_outlined, color: purple),
              title: const Text('Phone'),
              subtitle: Text(AppState.currentUserPhone.isEmpty ? 'Not added yet' : AppState.currentUserPhone)),
            const Divider(),
            const ListTile(leading: Icon(Icons.info_outline, color: purple),
              title: Text('Account type'), subtitle: Text('Demo account — no server connection')),
          ],
        ),
        bottomNavigationBar: const BottomNav(index: 3),
      );
}
