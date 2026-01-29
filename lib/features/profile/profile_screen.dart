import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/core/services/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://picsum.photos/seed/profile/200'),
            ),
            const SizedBox(height: 16),
            FutureBuilder<String?>(
              future: authService.getPhoneNumber(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasData) {
                  return Text(snapshot.data ?? 'No phone number', style: Theme.of(context).textTheme.titleLarge);
                } else {
                  return const Text('No phone number');
                }
              },
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () async {
                await authService.logout();
                context.go('/login');
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
