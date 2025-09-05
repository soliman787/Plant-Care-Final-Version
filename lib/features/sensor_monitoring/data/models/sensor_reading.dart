import 'package:equatable/equatable.dart';

class SensorReading extends Equatable {
  final double airHumidity;
  final double temperature;
  final double soilMoisture;
  final bool hasMovement;
  final double atmosphericPressure;
  final double soilHumidity;
  final String airQuality;

  const SensorReading({
    required this.airHumidity,
    required this.temperature,
    required this.soilMoisture,
    required this.hasMovement,
    required this.atmosphericPressure,
    required this.soilHumidity,
    required this.airQuality,
  });

  factory SensorReading.fromJson(Map<String, dynamic> json) {
    return SensorReading(
      airHumidity: json['airHumidity']?.toDouble() ?? 0.0,
      temperature: json['temperature']?.toDouble() ?? 0.0,
      soilMoisture: json['soilMoisture']?.toDouble() ?? 0.0,
      hasMovement: json['hasMovement'] ?? false,
      atmosphericPressure: json['atmosphericPressure']?.toDouble() ?? 0.0,
      soilHumidity: json['soilHumidity']?.toDouble() ?? 0.0,
      airQuality: json['airQuality'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'airHumidity': airHumidity,
      'temperature': temperature,
      'soilMoisture': soilMoisture,
      'hasMovement': hasMovement,
      'atmosphericPressure': atmosphericPressure,
      'soilHumidity': soilHumidity,
      'airQuality': airQuality,
    };
  }

  @override
  List<Object?> get props => [
        airHumidity,
        temperature,
        soilMoisture,
        hasMovement,
        atmosphericPressure,
        soilHumidity,
        airQuality,
      ];
} 