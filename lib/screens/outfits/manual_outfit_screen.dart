import 'package:flutter/material.dart';
import '../../database/database_helper.dart';

class ManualOutfitScreen extends StatelessWidget {
  const ManualOutfitScreen({
    super.key,
    required this.style,
    required this.season,
    required this.occasion,
  });
  final String style;
  final String season;
  final String occasion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create your outfit')),
      body: const Center(
        child: Text(
          'Choose your clothes from your wardrobe and create your outfit.',
        ),
      ),
    );
  }
}
