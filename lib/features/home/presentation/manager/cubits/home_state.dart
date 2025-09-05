import '../../../data/models/weather_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final WeatherModel weather;

  HomeSuccess(this.weather);
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
} 