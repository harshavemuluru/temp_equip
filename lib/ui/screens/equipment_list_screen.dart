import 'package:flutter/material.dart';
import 'package:myapp/core/models/equipment.dart';
import 'package:myapp/core/services/api_service.dart';
import 'package:myapp/core/services/auth_service.dart';
import 'package:myapp/ui/screens/login_screen.dart';

class EquipmentListScreen extends StatefulWidget {
  const EquipmentListScreen({super.key});

  @override
  State<EquipmentListScreen> createState() => _EquipmentListScreenState();
}

class _EquipmentListScreenState extends State<EquipmentListScreen> {
  final _apiService = ApiService();
  final _authService = AuthService();
  late Future<List<Equipment>> _equipmentFuture;

  @override
  void initState() {
    super.initState();
    _equipmentFuture = _apiService.getEquipmentTypes();
  }

  void _logout() async {
    await _authService.logout();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipment'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: FutureBuilder<List<Equipment>>(
        future: _equipmentFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No equipment found.'));
          } else {
            final equipment = snapshot.data!;
            return ListView.builder(
              itemCount: equipment.length,
              itemBuilder: (context, index) {
                final item = equipment[index];
                return ListTile(
                  leading: Image.asset(item.image, width: 50, height: 50, fit: BoxFit.cover,),
                  title: Text(item.name),
                  subtitle: Text(item.category),
                  onTap: () {
                    // TODO: Navigate to rental request screen
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
