/// Result of a BMI calculation with value and classification label.
class BmiResult {
  const BmiResult({
    required this.value,
    required this.classification,
  });

  final double value;
  final String classification;
}
