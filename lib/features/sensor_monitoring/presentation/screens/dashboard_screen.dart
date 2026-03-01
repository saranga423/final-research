import 'package:flutter/material.dart';
import '../../../../injection_container.dart';
import '../controllers/sensor_controller.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sensorController = sl<SensorController>(); // ✅ typed GetIt

    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
                "Temperature: ${sensorController.temperature.toStringAsFixed(1)} °C"),
            Text("Humidity: ${sensorController.humidity.toStringAsFixed(1)} %"),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                sensorController.updateSensorData(30.5, 70.2);
              },
              child: const Text("Simulate Sensor Update"),
            ),
          ],
        ),
      ),
    );
  }
}
