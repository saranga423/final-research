import 'package:flutter/material.dart';
import '../../domain/entities/analytics_data.dart';
import '../widgets/performance_chart.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  // Replace this mock with API/DB data later.
  late final List<AnalyticsData> data;

  @override
  void initState() {
    super.initState();
    data = _mockAnalytics();
  }

  @override
  Widget build(BuildContext context) {
    final temps = data.map((e) => e.temperature).toList();
    final hums = data.map((e) => e.humidity).toList();
    final soils = data.map((e) => e.soilMoisture).toList();
    final lights = data.map((e) => e.light).toList();

    final readyCount = data.where((e) => e.pollinationStatus == "READY").length;
    final total = data.length;

    return Scaffold(
      appBar: AppBar(title: const Text("Analytics")),
      body: ListView(
        children: [
          _SummaryCard(
            total: total,
            readyCount: readyCount,
            last: data.isNotEmpty ? data.last : null,
          ),
          PerformanceChart(
            title: "Temperature Trend",
            unit: "°C",
            values: temps,
            minY: 0,
            maxY: 50,
          ),
          PerformanceChart(
            title: "Humidity Trend",
            unit: "%",
            values: hums,
            minY: 0,
            maxY: 100,
          ),
          PerformanceChart(
            title: "Soil Moisture Trend",
            unit: "%",
            values: soils,
            minY: 0,
            maxY: 100,
          ),
          PerformanceChart(
            title: "Light Intensity Trend",
            unit: "lux",
            values: lights,
          ),
        ],
      ),
    );
  }

  List<AnalyticsData> _mockAnalytics() {
    final now = DateTime.now();
    // 20 samples; newest last
    return List.generate(20, (i) {
      final t = now.subtract(Duration(minutes: (19 - i) * 10));
      final temp = 26 + (i % 5) * 1.2;
      final hum = 60 + (i % 6) * 2.0;
      final soil = 45 + (i % 7) * 1.5;
      final light = 20000 + (i % 8) * 1500.0;

      final status =
          (temp >= 25 && temp <= 35 && hum >= 60) ? "READY" : "NOT_READY";

      return AnalyticsData(
        timestamp: t,
        temperature: temp,
        humidity: hum,
        soilMoisture: soil,
        light: light,
        pollinationStatus: status,
        detectedFlower: (i % 3 == 0) ? "female" : null,
        confidence: (i % 3 == 0) ? 0.92 : null,
      );
    });
  }
}

class _SummaryCard extends StatelessWidget {
  final int total;
  final int readyCount;
  final AnalyticsData? last;

  const _SummaryCard({
    required this.total,
    required this.readyCount,
    required this.last,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ratio = total == 0 ? 0 : (readyCount / total);

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Summary", style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text("Samples: $total"),
            Text("Ready events: $readyCount"),
            Text("Readiness rate: ${(ratio * 100).toStringAsFixed(1)}%"),
            const SizedBox(height: 10),
            if (last != null) ...[
              const Divider(),
              Text("Latest Snapshot", style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              Text("Temp: ${last!.temperature.toStringAsFixed(1)} °C"),
              Text("Humidity: ${last!.humidity.toStringAsFixed(1)} %"),
              Text("Soil: ${last!.soilMoisture.toStringAsFixed(1)} %"),
              Text("Light: ${last!.light.toStringAsFixed(0)} lux"),
              Text("Status: ${last!.pollinationStatus}"),
              if (last!.detectedFlower != null)
                Text(
                    "Flower: ${last!.detectedFlower} (${((last!.confidence ?? 0) * 100).toStringAsFixed(1)}%)"),
            ],
          ],
        ),
      ),
    );
  }
}
