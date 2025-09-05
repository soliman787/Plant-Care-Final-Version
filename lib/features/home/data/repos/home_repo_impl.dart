import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/networking/api_constant.dart';
import '../models/weather_model.dart';
import 'home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  @override
  Future<WeatherModel> getWeather(double lat, double lon) async {
    try {
      final response = await http.get(
        Uri.parse(
          'http://api.weatherapi.com/v1/forecast.json?key=${ApiConstants.weatherApiKey}&q=$lat,$lon&days=1&aqi=yes&alerts=no',
        ),
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
} 