class Validators {
  Validators._();

  static String? requiredField(String? value, {String fieldName = "Field"}) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return "Email is required";

    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+$",
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return "Invalid email address";
    }
    return null;
  }

  static String? password(
    String? value, {
    int minLength = 8,
    bool requireUpper = true,
    bool requireLower = true,
    bool requireNumber = true,
  }) {
    if (value == null || value.isEmpty) return "Password is required";
    if (value.length < minLength)
      return "Password must be at least $minLength characters";

    if (requireUpper && !RegExp(r'[A-Z]').hasMatch(value)) {
      return "Password must include an uppercase letter";
    }
    if (requireLower && !RegExp(r'[a-z]').hasMatch(value)) {
      return "Password must include a lowercase letter";
    }
    if (requireNumber && !RegExp(r'\d').hasMatch(value)) {
      return "Password must include a number";
    }

    return null;
  }

  static String? numeric(String? value, {String fieldName = "Value"}) {
    if (value == null || value.trim().isEmpty) return "$fieldName is required";
    final v = double.tryParse(value.trim());
    if (v == null) return "$fieldName must be numeric";
    return null;
  }

  static String? range(
    String? value, {
    required double min,
    required double max,
    String fieldName = "Value",
  }) {
    final numericError = numeric(value, fieldName: fieldName);
    if (numericError != null) return numericError;

    final v = double.parse(value!.trim());
    if (v < min || v > max) {
      return "$fieldName must be between $min and $max";
    }
    return null;
  }

  static String? confidenceScore(String? value) {
    // common for ML outputs: 0..1
    return range(value, min: 0.0, max: 1.0, fieldName: "Confidence");
  }
}
