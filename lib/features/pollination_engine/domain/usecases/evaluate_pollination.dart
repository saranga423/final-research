class EvaluatePollination {
  String call(double temperature, double humidity, String flowerType) {
    if (flowerType == "Female Flower Detected" &&
        temperature >= 25 &&
        temperature <= 35 &&
        humidity >= 60) {
      return "Optimal Pollination Window";
    }
    return "Not Suitable for Pollination";
  }
}
