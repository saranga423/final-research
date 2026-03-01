// ignore_for_file: unused_import

import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class TFLiteFlowerDetector {
  late Interpreter _interpreter;
  late List<String> _labels;

  final int inputSize = 224;
  final double threshold = 0.5;

  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset(
      'assets/models/flower_classifier.tflite',
    );

    final labelsData = await rootBundle.loadString('assets/models/labels.txt');
    _labels = labelsData.split('\n');
  }

  Future<Map<String, dynamic>> runInference(String imagePath) async {
    final input = _preprocessImage(File(imagePath));
    final output =
        List.filled(_labels.length, 0.0).reshape([1, _labels.length]);

    _interpreter.run(input, output);

    final confidences = output[0] as List<double>;

    double maxConfidence = 0;
    int maxIndex = 0;

    for (int i = 0; i < confidences.length; i++) {
      if (confidences[i] > maxConfidence) {
        maxConfidence = confidences[i];
        maxIndex = i;
      }
    }

    return {
      "label": _labels[maxIndex],
      "confidence": maxConfidence,
    };
  }

  List<List<List<List<dynamic>>>> _preprocessImage(File file) {
    img.Image? image = img.decodeImage(file.readAsBytesSync());
    image = img.copyResize(image!, width: inputSize, height: inputSize);

    final input = List.generate(
      1,
      (_) => List.generate(
        inputSize,
        (y) => List.generate(
          inputSize,
          (x) {
            final pixel = image!.getPixelRgba(x, y);
            return [
              (pixel >> 16 & 0xFF) / 255.0,
              (pixel >> 8 & 0xFF) / 255.0,
              (pixel & 0xFF) / 255.0,
            ];
          },
        ),
      ),
    );

    return input;
  }

  void dispose() {
    _interpreter.close();
  }
}

extension on img.Image {
  getPixelRgba(int x, int y) {}
}
