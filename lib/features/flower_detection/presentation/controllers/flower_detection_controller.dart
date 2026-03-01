import 'package:flutter/material.dart';

class FlowerDetectionController extends ChangeNotifier {
  String result = "No detection";

  Future<void> detectFlower() async {
    await Future.delayed(const Duration(seconds: 1));
    result = "Female Flower Detected";
    notifyListeners();
  }
}
