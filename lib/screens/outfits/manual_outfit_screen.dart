import 'package:flutter/material.dart';
import 'dart:io';
import '../../database/database_helper.dart';

class ManualOutfitScreen extends StatefulWidget {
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
  State<ManualOutfitScreen> createState() => _ManualOutfitScreenState();
}

class _ManualOutfitScreenState extends State<ManualOutfitScreen> {
  List<Map<String, dynamic>> clothes = [];

  @override
  void initState() {
    super.initState();
    loadClothes();
  }

  Future<void> loadClothes() async {
    final savedClothes = await dbhelper.getAllClothes();

    setState(() {
      clothes = savedClothes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create your outfit')),
      body: GridView.builder(
        itemCount: clothes.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final clothing = clothes[index];
          return Card(child: Column(
            children:[
              Image.file(
                File(clothing['imagePath']),
                fit: BoxFit.cover,
                height: 170,
                width: double.infinity,

              ),
              Text(clothing['category']),
            ]
          ));
        },
      ),
    );
  }
}
