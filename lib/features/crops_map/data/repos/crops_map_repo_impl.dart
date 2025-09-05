import 'package:plant_care_pre_release/features/crops_map/data/repos/crops_map_repo.dart';

import '../models/map_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
class CropsMapRepoImpl implements CropsMapRepo {

  CropsMapRepoImpl();

  @override
  Future<List<MapModel>> getMap() async {
    try {
      final response = await http.get(Uri.parse(
          'https://nominatim.openstreetmap.org/search?format=json&country=Egypt'));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        if (data.isEmpty) {
          throw Exception("Map not found.");
        }
        return data.map((station) => MapModel.fromJson(station)).toList();
      } else {
        throw Exception("API Error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Network Error: $e");
    }
  }
}