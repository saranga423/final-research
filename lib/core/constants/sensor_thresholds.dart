class SensorThresholds {
  SensorThresholds._();

  // Temperature (°C)
  static const double minTemperature = 25.0;
  static const double maxTemperature = 35.0;

  // Humidity (%)
  static const double minHumidity = 60.0;
  static const double maxHumidity = 90.0;

  // Soil Moisture (%)
  static const double minSoilMoisture = 40.0;
  static const double maxSoilMoisture = 80.0;

  // Light Intensity (Lux)
  static const double minLightIntensity = 15000;
  static const double maxLightIntensity = 80000;

  static bool isOptimal({
    required double temperature,
    required double humidity,
    required double soilMoisture,
    required double light,
  }) {
    return temperature >= minTemperature &&
        temperature <= maxTemperature &&
        humidity >= minHumidity &&
        humidity <= maxHumidity &&
        soilMoisture >= minSoilMoisture &&
        soilMoisture <= maxSoilMoisture &&
        light >= minLightIntensity &&
        light <= maxLightIntensity;
  }
}
