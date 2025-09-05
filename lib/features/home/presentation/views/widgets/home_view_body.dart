import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:plant_care_pre_release/core/widgets/custom_card.dart';
import 'package:plant_care_pre_release/features/home/presentation/views/widgets/home_crops_list_view_item.dart';
import 'package:plant_care_pre_release/features/home/presentation/views/widgets/home_search_text_field.dart';
import 'package:plant_care_pre_release/features/home/presentation/views/widgets/treat_your_crop_card.dart';

import 'package:plant_care_pre_release/features/results/presentation/views/results_view.dart';
import 'package:plant_care_pre_release/generated/assets.dart';
import 'package:badges/badges.dart' as badges;
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/current_user_cubit/current_user_cubit.dart';
import 'package:plant_care_pre_release/features/home/presentation/manager/cubits/home_cubit.dart';
import 'package:plant_care_pre_release/features/home/presentation/manager/cubits/home_state.dart';
import '../../../../../core/utils/styles.dart';
import '../../../../../generated/l10n.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  String _location = 'Loading...';
  String _formattedDate = '';

  @override
  void initState() {
    super.initState();
    _getCurrentDate();
    _getCurrentLocation();
    // Get weather data for Paris coordinates
    context.read<HomeCubit>().getWeather(48.8567, 2.3508);
  }

  void _getCurrentDate() {
    final now = DateTime.now();
    final formatter = DateFormat('MMMM d');
    setState(() {
      _formattedDate = formatter.format(now);
    });
  }

  Future<String> _getCityNameFromCoordinates(double lat, double lon) async {
    try {
      final response = await http.get(
        Uri.parse('https://nominatim.openstreetmap.org/reverse?format=json&lat=$lat&lon=$lon&zoom=10&addressdetails=1'),
        headers: {'User-Agent': 'PlantCareApp/1.0'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final address = data['address'];
        
        // Try to get the city name in this order: city, town, village, municipality
        return address['city'] ?? 
               address['town'] ?? 
               address['village'] ?? 
               address['municipality'] ?? 
               address['state'] ?? 
               'Unknown City';
      }
    } catch (e) {
      debugPrint('Error getting city name: $e');
    }
    return 'Unknown City';
  }

  Future<void> _getCurrentLocation() async {
    try {
      // Check if location permission is granted
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            _location = 'Location permission denied';
          });
          return;
        }
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      // Get city name using OpenStreetMap
      final cityName = await _getCityNameFromCoordinates(
        position.latitude,
        position.longitude,
      );

      setState(() {
        _location = cityName;
      });
    } catch (e) {
      debugPrint('Error getting location: $e');
      setState(() {
        _location = 'Unknown City';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
            
        List<String> crops = [
      Assets.imagesPota,
      Assets.imagesC1,
      Assets.imagesC2,
      Assets.imagesC3,
      Assets.imagesC4,
      Assets.imagesC5,
      Assets.imagesC6,
    ];
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is HomeSuccess) {
          final weather = state.weather;
          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(
                    height: 25,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BlocBuilder<CurrentUserCubit, CurrentUserState>(
                              builder: (context, state) {
                                if (state is CurrentUserSuccess) {
                                  return Text(
                                    '${S.of(context).Welcome} ${state.user.name} !',
                                    style: Styles.styleMedium20.copyWith(color: Colors.white),
                                  );
                                }
                                return Text(
                                  '${S.of(context).Welcome}',
                                  style: Styles.styleMedium20.copyWith(color: Colors.white),
                                );
                              },
                            ),
                            Text(
                              S.of(context).HomeSentence,
                              style: Styles.styleMedium20.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF888888)),
                            ),
                          ],
                        ),
                        const Spacer(),
                        badges.Badge(
                          showBadge: true,
                          position: badges.BadgePosition.topEnd(top: 0, end: 3),
                          badgeContent: const Text(
                            '3',
                            style: TextStyle(color: Colors.white),
                          ),
                          badgeStyle: badges.BadgeStyle(
                            shape: badges.BadgeShape.circle,
                            badgeColor: Colors.red,
                            padding: const EdgeInsets.all(5),
                            borderRadius: BorderRadius.circular(4),
                            borderSide:
                                const BorderSide(color: Colors.white, width: .8),
                          ),
                          child: IconButton(
                              onPressed: () {},
                              icon: SvgPicture.asset(Assets.imagesNotification)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const HomeSearchTextField(),
                  const SizedBox(
                    height: 32,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 23, right: 23,bottom: 24),
                    child: Text(
                      S.of(context).YourCrops,
                      style: Styles.styleRegularInterLight22
                          .copyWith(fontWeight: FontWeight.w500, color: Colors.white),
                    ),
                  ),
                  Stack(
                    children: [
                      SizedBox(
                        height: 56,
                        child: ListView.builder(
                            itemCount: crops.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index)
                            {
                              return HomeCropsListViewItem(crops: crops[index]);
                            }),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 23, right: 23, bottom: 8),
                    child: Text(
                      S.of(context).WeatherConditions,
                      style: Styles.styleRegularInterLight22
                          .copyWith(fontWeight: FontWeight.w500, color: Colors.white),
                    ),
                  ),
                  Card(
                    color: const Color(0xFF292929),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      side: const BorderSide(
                        color: Color(0xFF838383),
                        width: 1,
                      ),
                    ),
                    elevation: 0,
                    margin: const EdgeInsets.all(16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _formattedDate,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _location,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              CachedNetworkImage(
                                imageUrl: 'https:${weather.current.condition.icon}',
                                placeholder: (context, url) => const CircularProgressIndicator(),
                                errorWidget: (context, url, error) => const Icon(Icons.error),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            '${weather.current.tempC.toStringAsFixed(1)}°C',
                            style: const TextStyle(
                              fontSize: 48,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            weather.current.condition.text,
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildWeatherInfo(
                                'Humidity',
                                '${weather.current.humidity}%',
                              ),
                              _buildWeatherInfo(
                                'Wind',
                                '${weather.current.windKph} km/h',
                              ),
                              _buildWeatherInfo(
                                'Feels Like',
                                '${weather.current.feelslikeC.toStringAsFixed(1)}°C',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                     
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 23, right: 23, bottom: 24, top: 8),
                    child: Text(
                      S.of(context).Treat,
                      style: Styles.styleRegularInterLight22
                          .copyWith(fontWeight: FontWeight.w500, color: Colors.white),
                    ),
                  ),
                  TreatYourCropCard(
                    onPressed: () {
                      _showCropSelectionPopup(context); // Show the popup
            
                    },
                  ),
                  const SizedBox(
                    height: 46,
                  ),
                  CustomCard(
                    onPressed: (){
                      // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const PetsAndDiseaseView()));
                    },
                    image: Assets.imagesVirus,
                    text: S.of(context).disease,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  CustomCard(
                    onPressed: (){
                      // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const ResultsView()));
                    },
                    image: Assets.imagesDoc,
                    text: S.of(context).consultant,
                  ),
                  const SizedBox(
                    height: 70,
                  )
                ],
              ),
            ),
          );
        } else if (state is HomeError) {
          return Center(child: Text(state.message));
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildWeatherInfo(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
                            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
                                        color: Colors.white,

            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Future<void> _handleCropButton(BuildContext context, String modelPath, String cropName) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    try {
      final interpreter = await Interpreter.fromAsset(modelPath);
      // For simplicity, we assume the model expects a 224x224 image and outputs a single label
      // You may need to adjust preprocessing and output parsing for your model
      // For now, we just pass a dummy input
      var input = List.generate(1, (_) => List.generate(224, (_) => List.generate(224, (_) => List.filled(3, 0.0))));
      // Dynamically get output shape
      final outputShapes = interpreter.getOutputTensor(0).shape;
      var output = List.generate(outputShapes[0], (_) => List.filled(outputShapes[1], 0.0));
      interpreter.run(input, output);
      print('Model output: ' + output.toString());
      // Find max value in output array
      double maxValue = output[0][0];
      for (int i = 0; i < output[0].length; i++) {
        if (output[0][i] > maxValue) {
          maxValue = output[0][i];
        }
      }
      int intKey = maxValue.toInt();
      // Maps for decoding
      final fieldCropsMap = {
        0: 'Corn Common rust',
        1: 'Corn Gray leaf spot',
        2: 'Corn Healthy',
        3: 'Corn Northern Leaf Blight',
        4: 'Rice_healthy',
        5: 'Ricehispa',
        6: 'Riceleaf_blast',
        7: 'Riceneck_blast',
        8: 'Wheatbrown_rust',
        9: 'Wheathealthy',
        10: 'Wheatseptoria',
        11: 'Wheat_yellow_rust',
      };
      final fruitsCropsMap = {
        0: 'Citrus Black spot',
        1: 'Citrus Healthy',
        2: 'Citrus canker',
        3: 'Citrus greening',
        4: 'Grape Black Measles',
        5: 'Grape Black rot',
        6: 'Grape Healthy',
        7: 'Grape Isariopsis Leaf Spot',
        8: 'Strawberry Healthy',
        9: 'Strawberry Leaf scorch',
      };
      final industrialCropsMap = {
        0: 'Cotton_Aphids',
        1: 'Cotton_Bacterial Blight',
        2: 'Cotton_Leaf Curl Disease',
        3: 'Cotton_Powdery Mildew',
        4: 'Cotton_Target spot',
        5: 'Cotton_boll rot',
        6: 'Cotton_fresh cotton leaf',
        7: 'Cotton_wilt',
        8: 'Sugarcane_bacterial_blight',
        9: 'Sugarcanehealthy',
        10: 'Sugarcanered_rot',
        11: 'Sugarcanered_stripe',
        12: 'Sugarcane_rust',
        13: 'fresh cotton plant',
      };
      final vegetableCropsMap = {
        0: 'Potato Early blight',
        1: 'Potato Healthy',
        2: 'Potato Late blight',
        3: 'Tomato Bacterial spot',
        4: 'Tomato Early blight',
        5: 'Tomato Healthy',
        6: 'Tomato Late blight',
        7: 'Tomato Leaf Mold',
        8: 'Tomato Mosaic virus',
        9: 'Tomato Septoria leaf spot',
        10: 'Tomato Spider mites',
        11: 'Tomato Target Spot',
        12: 'Tomato Yellow Leaf Curl Virus',
      };
      String decodedLabel = '';
      if (modelPath.contains('Field_Crops')) {
        decodedLabel = fieldCropsMap[intKey] ?? 'Unknown';
      } else if (modelPath.contains('Fruits_Crops')) {
        decodedLabel = fruitsCropsMap[intKey] ?? 'Unknown';
      } else if (modelPath.contains('Industrial_Crops')) {
        decodedLabel = industrialCropsMap[intKey] ?? 'Unknown';
      } else if (modelPath.contains('Vegetables_Crops')) {
        decodedLabel = vegetableCropsMap[intKey] ?? 'Unknown';
      } else {
        decodedLabel = 'Unknown';
      }
      // Medicine maps
      final fieldCropsMedicineMap = {
        'Corn Common rust': 'Apply fungicides; plant resistant hybrids',
        'Corn Gray leaf spot': 'Use resistant varieties; apply fungicides',
        'Corn Healthy': 'No treatment needed',
        'Corn Northern Leaf Blight': 'Apply fungicides like azoxystrobin; rotate crops',
        'Rice_healthy': 'No treatment needed',
        'Ricehispa': 'Apply insecticides like carbaryl; destroy affected leaves',
        'Riceleaf_blast': 'Use resistant varieties; apply tricyclazole fungicide',
        'Riceneck_blast': 'Improve drainage; apply fungicides like tricyclazole',
        'Wheatbrown_rust': 'Use resistant varieties; apply fungicides like propiconazole',
        'Wheathealthy': 'No treatment needed',
        'Wheatseptoria': 'Apply fungicides like tebuconazole; ensure proper spacing',
        'Wheat_yellow_rust': 'Use resistant varieties; apply systemic fungicides',
      };
      final fruitsCropsMedicineMap = {
        'Citrus Black spot': 'Apply fungicides like strobilurins; remove fallen leaves',
        'Citrus Healthy': 'No treatment needed',
        'Citrus canker': 'Apply copper sprays; remove infected twigs',
        'Citrus greening': 'Control psyllid vectors; remove infected trees',
        'Grape Black Measles': 'Use fungicides; manage irrigation properly',
        'Grape Black rot': 'Apply fungicides like myclobutanil; prune infected areas',
        'Grape Healthy': 'No treatment needed',
        'Grape Isariopsis Leaf Spot': 'Use copper-based fungicides; improve airflow',
        'Strawberry Healthy': 'No treatment needed',
        'Strawberry Leaf scorch': 'Remove infected leaves; use fungicides like captan',
      };
      final industrialCropsMedicineMap = {
        'Cotton_Aphids': 'Use insecticides like imidacloprid; encourage natural predators',
        'Cotton_Bacterial Blight': 'Plant resistant varieties; use copper-based bactericides',
        'Cotton_Leaf Curl Disease': 'Control whiteflies; use virus-free seeds',
        'Cotton_Powdery Mildew': 'Use sulfur-based or systemic fungicides',
        'Cotton_Target spot': 'Apply fungicides like azoxystrobin; improve air circulation',
        'Cotton_boll rot': 'Improve field drainage; apply fungicides as needed',
        'Cotton_fresh cotton leaf': 'No treatment needed',
        'Cotton_wilt': 'Use resistant cultivars; rotate crops',
        'Sugarcane_bacterial_blight': 'Use disease-free setts; apply copper-based sprays',
        'Sugarcanehealthy': 'No treatment needed',
        'Sugarcanered_rot': 'Remove infected stalks; use resistant varieties',
        'Sugarcanered_stripe': 'Apply copper fungicides; use healthy planting material',
        'Sugarcane_rust': 'Apply fungicides; use resistant varieties',
        'fresh cotton plant': 'No treatment needed',
      };
      final vegetableCropsMedicineMap = {
        'Potato Early blight': 'Apply fungicides like chlorothalonil or mancozeb; use resistant varieties',
        'Potato Healthy': 'No treatment needed',
        'Potato Late blight': 'Use fungicides such as metalaxyl or copper-based sprays; destroy infected plants',
        'Tomato Bacterial spot': 'Use copper-based bactericides and resistant cultivars',
        'Tomato Early blight': 'Apply fungicides like chlorothalonil or mancozeb; rotate crops',
        'Tomato Healthy': 'No treatment needed',
        'Tomato Late blight': 'Use fungicides (e.g., chlorothalonil, mancozeb); remove infected foliage',
        'Tomato Leaf Mold': 'Ensure good ventilation; use fungicides like mancozeb',
        'Tomato Mosaic virus': 'Remove infected plants; disinfect tools; use resistant seeds',
        'Tomato Septoria leaf spot': 'Apply fungicides like chlorothalonil; remove lower leaves',
        'Tomato Spider mites': 'Use miticides or neem oil; increase humidity',
        'Tomato Target Spot': 'Use fungicides; avoid overhead irrigation',
        'Tomato Yellow Leaf Curl Virus': 'Control whiteflies; remove infected plants; use resistant varieties',
      };
      String medicine = '';
      if (modelPath.contains('Field_Crops')) {
        medicine = fieldCropsMedicineMap[decodedLabel] ?? '';
      } else if (modelPath.contains('Fruits_Crops')) {
        medicine = fruitsCropsMedicineMap[decodedLabel] ?? '';
      } else if (modelPath.contains('Industrial_Crops')) {
        medicine = industrialCropsMedicineMap[decodedLabel] ?? '';
      } else if (modelPath.contains('Vegetables_Crops')) {
        medicine = vegetableCropsMedicineMap[decodedLabel] ?? '';
      }
      String result = decodedLabel;
      Navigator.of(context).pop(); // Remove loading
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ResultsView(
            imageFile: File(pickedFile.path),
            result: result,
            cropName: cropName,
            medicine: medicine,
            modelPath: modelPath,
          ),
        ),
      );
    } catch (e) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error running model: ' + e.toString())),
      );
    }
  }

  void _showCropSelectionPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          elevation: .8,
          backgroundColor: const Color(0xFF292929),
          title: const Text("Select Crop",style: TextStyle(
            color: Colors.white
          ),),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 165,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                   backgroundColor: const Color(0xff043a047),
                  ),
                  onPressed: () {
                    _handleCropButton(context, 'assets/models/Field_Crops.tflite', 'Field Crops');
                  },
                  child: Text("Field Crops",style: TextStyle(color: Colors.white),),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 165,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff043a047),
                  ),
                  onPressed: () {
                    _handleCropButton(context, 'assets/models/Fruits_Crops.tflite', 'Fruits Crops');
                  },
                  child: const Text("Fruits Crops",style: TextStyle(color: Colors.white),),
                ),
              ),
              const SizedBox(height: 10),
               SizedBox(
                 width: 165 ,
                 child: ElevatedButton(
                   style: ElevatedButton.styleFrom(
                     backgroundColor:  const Color(0xff043a047),
                   ),
                  onPressed: () {
                    _handleCropButton(context, 'assets/models/Industrial_Crops.tflite', 'Industrial Crops');
                  },
                  child: const Text("Industrial Crops",style: TextStyle(color: Colors.white),),
                               ),
               ),
                const SizedBox(height: 10),
                SizedBox(
                 width: 165 ,
                 child: ElevatedButton(
                   style: ElevatedButton.styleFrom(
                     backgroundColor:  const Color(0xff043a047),
                   ),
                  onPressed: () {
                    _handleCropButton(context, 'assets/models/Vegetables_Crops.tflite', 'Vegetables Crops');
                  },
                  child: const Text("Vegetables Crops",style: TextStyle(color: Colors.white),),
                               ),
               ),
            ],
          ),
        );
      },
    );
  }
}


