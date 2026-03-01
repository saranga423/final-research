import '../../domain/entities/analytics_data.dart';

class AnalyticsModel {
  final DateTime timestamp;
  final double temperature;
  final double humidity;
  final double soilMoisture;
  final double light;
  final String pollinationStatus; // e.g., READY / NOT READY
  final String? detectedFlower; // e.g., male/female or null
  final double? confidence; // 0..1 or null

  AnalyticsModel({
    required this.timestamp,
    required this.temperature,
    required this.humidity,
    required this.soilMoisture,
    required this.light,
    required this.pollinationStatus,
    this.detectedFlower,
    this.confidence,
  });

  factory AnalyticsModel.fromJson(Map<String, dynamic> json) {
    return AnalyticsModel(
      timestamp: DateTime.parse(json['timestamp'] as String),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      soilMoisture: (json['soilMoisture'] as num).toDouble(),
      light: (json['light'] as num).toDouble(),
      pollinationStatus: (json['pollinationStatus'] as String),
      detectedFlower: json['detectedFlower'] as String?,
      confidence: (json['confidence'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        "timestamp": timestamp.toIso8601String(),
        "temperature": temperature,
        "humidity": humidity,
        "soilMoisture": soilMoisture,
        "light": light,
        "pollinationStatus": pollinationStatus,
        "detectedFlower": detectedFlower,
        "confidence": confidence,
      };

  AnalyticsData toEntity() => AnalyticsData(
        timestamp: timestamp,
        temperature: temperature,
        humidity: humidity,
        soilMoisture: soilMoisture,
        light: light,
        pollinationStatus: pollinationStatus,
        detectedFlower: detectedFlower,
        confidence: confidence,
      );

  static AnalyticsModel fromEntity(AnalyticsData e) => AnalyticsModel(
        timestamp: e.timestamp,
        temperature: e.temperature,
        humidity: e.humidity,
        soilMoisture: e.soilMoisture,
        light: e.light,
        pollinationStatus: e.pollinationStatus,
        detectedFlower: e.detectedFlower,
        confidence: e.confidence,
      );
}
