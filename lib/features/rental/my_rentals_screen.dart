import 'package:flutter/material.dart';

class MyRentalsScreen extends StatelessWidget {
  const MyRentalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Rentals'),
      ),
      body: const Center(
        child: Text('You have no rentals yet.'),
      ),
    );
  }
}
