import 'dart:io';

import 'package:flutter/material.dart';

import 'add_new_clothes_screen.dart';
import '../../database/database_helper.dart';

class CategoryScreen extends StatefulWidget {
  final String categoryName;

  const CategoryScreen({super.key, required this.categoryName});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  List<Map<String, dynamic>> clothes = [];

  @override
  void initState() {
    super.initState();
    loadClothes();
  }

  Future<void> loadClothes() async {
    final db = await dbhelper.database;

    final savedClothes = await db.query(
      'clothes',
      where: 'category = ?',
      whereArgs: [widget.categoryName],
    );

    setState(() {
      clothes = savedClothes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),

      body: clothes.isEmpty
          ? const Center(child: Text('No clothes added yet'))
          : GridView.builder(
              padding: const EdgeInsets.all(16),

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),

              itemCount: clothes.length,

              itemBuilder: (context, index) {
                final String imagePath = clothes[index]['imagePath'];

                return Stack(
                  children: [
                    Image.file(
                      File(imagePath),
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                    Positioned(
                      top: 5,
                      right: 5,
                      child: IconButton(
                        onPressed: () async {
                          final db = await dbhelper.database;
                          await db.delete(
                            'clothes',
                            where: 'id = ?',
                            whereArgs: [clothes[index]['id']],
                          );
                          final file = File(imagePath);

                          if (await file.exists()) {
                            await file.delete();
                          }
                        },
                        icon: const Icon(
                          Icons.delete,
                          color: Color.fromARGB(255, 76, 76, 76),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newClothes = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AddNewClothesScreen(categoryName: widget.categoryName),
            ),
          );

          if (newClothes == true) {
            await loadClothes();
          }
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}
