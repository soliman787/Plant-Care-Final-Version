import '../models/weather_model.dart';

abstract class HomeRepo {
  Future<WeatherModel> getWeather(double lat, double lon);
}
