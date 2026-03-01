class AnalyticsData {
  final DateTime timestamp;
  final double temperature;
  final double humidity;
  final double soilMoisture;
  final double light;
  final String pollinationStatus;
  final String? detectedFlower;
  final double? confidence;

  AnalyticsData({
    required this.timestamp,
    required this.temperature,
    required this.humidity,
    required this.soilMoisture,
    required this.light,
    required this.pollinationStatus,
    this.detectedFlower,
    this.confidence,
  });
}
