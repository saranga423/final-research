import '../datasources/tflite_flower_detector.dart';

class FlowerRepositoryImpl implements FlowerRepository {
  final TFLiteFlowerDetector detector;

  FlowerRepositoryImpl(this.detector);

  @override
  Future<Flower> detectFlower(String imagePath) async {
    final result = await detector.runInference(imagePath);

    return Flower(
      label: result["label"],
      confidence: result["confidence"],
    );
  }
}

class FlowerRepository {
  Future<Flower> detectFlower(String imagePath) async {
    return Flower(label: "Mock Flower", confidence: 0.9);
  }
}

class   Interpreter {
  static Future<Interpreter> fromAsset(String path) async {
    return Interpreter();
  }

  void run(List<List<List<List<dynamic>>>> input, List<List<double>> output) {}
  
  void close() {}
}

class Flower {
  final String label;
  final double confidence;

  Flower({required this.label, required this.confidence});
}
