import 'dart:math';
import 'package:flutter/material.dart';

class PerformanceChart extends StatelessWidget {
  final List<double> values;
  final String title;
  final String unit;
  final double? minY;
  final double? maxY;

  const PerformanceChart({
    super.key,
    required this.values,
    required this.title,
    required this.unit,
    this.minY,
    this.maxY,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            SizedBox(
              height: 160,
              width: double.infinity,
              child: CustomPaint(
                painter: _LineChartPainter(
                  values: values,
                  minY: minY,
                  maxY: maxY,
                  strokeWidth: 2.5,
                  lineColor: theme.colorScheme.primary,
                  gridColor: theme.dividerColor.withOpacity(0.3),
                ),
              ),
            ),
            const SizedBox(height: 8),
            _StatsRow(values: values, unit: unit),
          ],
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final List<double> values;
  final String unit;

  const _StatsRow({required this.values, required this.unit});

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) return const SizedBox.shrink();
    final minV = values.reduce(min);
    final maxV = values.reduce(max);
    final avgV = values.reduce((a, b) => a + b) / values.length;

    Text styleNum(double v) => Text("${v.toStringAsFixed(1)} $unit");

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text("Min"),
          styleNum(minV),
        ]),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text("Avg"),
          styleNum(avgV),
        ]),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text("Max"),
          styleNum(maxV),
        ]),
      ],
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<double> values;
  final double? minY;
  final double? maxY;
  final double strokeWidth;
  final Color lineColor;
  final Color gridColor;

  _LineChartPainter({
    required this.values,
    required this.minY,
    required this.maxY,
    required this.strokeWidth,
    required this.lineColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final pad = 12.0;
    final chartW = size.width - pad * 2;
    final chartH = size.height - pad * 2;

    final minVal = minY ?? values.reduce(min);
    final maxVal = maxY ?? values.reduce(max);
    final range = (maxVal - minVal).abs() < 1e-9 ? 1.0 : (maxVal - minVal);

    // Grid
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    for (int i = 0; i <= 4; i++) {
      final y = pad + (chartH * i / 4);
      canvas.drawLine(Offset(pad, y), Offset(pad + chartW, y), gridPaint);
    }

    // Line path
    final path = Path();
    for (int i = 0; i < values.length; i++) {
      final x = pad + chartW * (i / (values.length - 1));
      final norm = (values[i] - minVal) / range;
      final y = pad + chartH * (1 - norm);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final linePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.minY != minY ||
        oldDelegate.maxY != maxY ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.gridColor != gridColor;
  }
}
