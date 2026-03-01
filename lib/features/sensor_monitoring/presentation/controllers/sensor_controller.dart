import 'package:flutter/foundation.dart';

class SensorController extends ChangeNotifier {
  double temperature = 0.0;
  double humidity = 0.0;

  void updateSensorData(double temp, double hum) {
    temperature = temp;
    humidity = hum;
    notifyListeners();
  }
}
