import 'package:flutter/material.dart';
import 'package:plant_care_pre_release/features/pests_and_diseases/presentation/views/widgets/disease_action.dart';
import 'package:plant_care_pre_release/generated/assets.dart';

class PetsAndDiseaseView extends StatefulWidget {
  const PetsAndDiseaseView({super.key});

  @override
  State<PetsAndDiseaseView> createState() => _PetsAndDiseaseViewState();
}

class _PetsAndDiseaseViewState extends State<PetsAndDiseaseView> {
  final List<String> crops = [
    'Tomato',
    'Potato',
    'Carrot',
    'Grape',
    'Apple',
  ];
  String selectedCrop = 'Tomato';

  // Simulated disease data for each crop
  final Map<String, List<Map<String, String>>> cropDiseases = {
    'Tomato': [
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
    ],
    // Add more crops and their diseases here
    'Potato': [
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
    ],
    'Carrot': [
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
    ],
    'Grape': [
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
    ],
    'Apple': [
      {
        'title': 'Base\nmold fungi',
        'image': Assets.imagesPests,
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final diseases = cropDiseases[selectedCrop] ?? [];
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Pests and Diseases', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 19.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dropdown menu
              Row(
                children: [
                  const Text(
                    'Information about plants',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white, width: .5),
                    ),
                    child: DropdownButton<String>(
                      value: selectedCrop,
                      dropdownColor: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      
                      iconEnabledColor: Colors.white,
                      underline: const SizedBox(),
                      style: const TextStyle(color: Colors.white),
                      items: crops.map((String crop) {
                        return DropdownMenuItem<String>(
                          value: crop,
                          child: Row(
                            children: [
                              Image.asset(
                                crop == 'Tomato' ? Assets.imagesTomatodd :
                                crop == 'Potato' ? Assets.imagesPotatodd :
                                crop == 'Carrot' ? Assets.imagesCarrotdd :
                                crop == 'Grape' ? Assets.imagesGrapedd :
                                Assets.imagesAppledd,
                                width: 22,
                                height: 22,
                              ),
                              const SizedBox(width: 8),
                              Text(crop, style: const TextStyle(color: Colors.white)),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedCrop = newValue!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Diseases may affect your crops',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8),
              const Text(
                'All pests and diseases that may appear in your crop at different stages',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 16),
              // Grid of disease cards
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.7,
                ),
                itemCount: diseases.length,
                itemBuilder: (context, index) {
                  final disease = diseases[index];
                  return DiseaseAction(
                    image: disease['image']!,
                    title: disease['title']!,
                  );
                },
              ),
                            const SizedBox(height: 16),

            ],
          ),
        ),
      ),
    );
  }
}
