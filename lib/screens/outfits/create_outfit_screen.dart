import 'package:flutter/material.dart';

import 'manual_outfit_screen.dart';

class CreateOutfitScreen extends StatefulWidget {
  const CreateOutfitScreen({super.key});

  @override
  State<CreateOutfitScreen> createState() => _CreateOutfitScreenState();
}

class _CreateOutfitScreenState extends State<CreateOutfitScreen> {
  String? selectedStyle;
  String? selectedSeason;
  String? selectedOccasion;

  bool checkSelections() {
    if (selectedStyle == null ||
        selectedSeason == null ||
        selectedOccasion == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select all options before proceeding.'),
        ),
      );

      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Outfit')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose your style',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                hintText: 'Select a style',
                border: OutlineInputBorder(),
              ),
              initialValue: selectedStyle,
              items: ['Casual', 'Formal', 'Dressy', 'Party'].map((style) {
                return DropdownMenuItem(value: style, child: Text(style));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedStyle = value;
                });
              },
            ),
            const SizedBox(height: 24),

            const Text(
              'Choose the season',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                hintText: 'Select a season',
                border: OutlineInputBorder(),
              ),
              initialValue: selectedSeason,
              items: ['Spring', 'Summer', 'Autumn', 'Winter', 'All Seasons']
                  .map((season) {
                    return DropdownMenuItem(value: season, child: Text(season));
                  })
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedSeason = value;
                });
              },
            ),
            const SizedBox(height: 24),

            const Text(
              'What is the occasion?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                hintText: 'Select an occasion',
                border: OutlineInputBorder(),
              ),
              initialValue: selectedOccasion,
              items:
                  [
                    'University',
                    'Work',
                    'Party',
                    'Casual outing',
                    'Formal event',
                    'Special event',
                  ].map((occasion) {
                    return DropdownMenuItem(
                      value: occasion,
                      child: Text(occasion),
                    );
                  }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedOccasion = value;
                });
              },
            ),
            const SizedBox(height: 32),

            const Text(
              'How would you like to create your outfit?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (checkSelections()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ManualOutfitScreen(
                          style: selectedStyle!,
                          season: selectedSeason!,
                          occasion: selectedOccasion!,
                        ),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.checkroom),
                label: const Text('Create Manually'),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (checkSelections()) {
                    // AI-powered outfit creation
                  }
                },
                icon: const Icon(Icons.auto_fix_high),
                label: const Text('Create it for me'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
