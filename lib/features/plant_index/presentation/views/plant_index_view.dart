import 'package:flutter/material.dart';
import '../../data/crop_categories.dart';

class PlantIndexView extends StatelessWidget {
  const PlantIndexView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Index'),
        backgroundColor: Colors.black87,
      ),
      backgroundColor: Colors.black87,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cropCategories.length,
        itemBuilder: (context, index) {
          final category = cropCategories[index];
          return Card(
            color: Colors.grey[900],
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ExpansionTile(
              title: Text(
                category['category'],
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: List<Widget>.from(
                      (category['crops'] as List<String>).map(
                        (crop) => Chip(
                          label: Text(
                            crop,
                            style: const TextStyle(color: Colors.white),
                          ),
                          backgroundColor: Colors.green[700],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
} 