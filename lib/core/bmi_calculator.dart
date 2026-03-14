import '../models/bmi_result.dart';

/// Limits for validation (optional, to avoid absurd values).
const double minHeightCm = 50;
const double maxHeightCm = 250;
const double minWeightKg = 20;
const double maxWeightKg = 300;

/// Pure BMI calculation and classification logic (no Flutter dependency).
/// Input: weight in kg, height in cm.
BmiResult? calculateBmi(double weightKg, double heightCm) {
  if (weightKg <= 0 || heightCm <= 0) return null;
  if (weightKg < minWeightKg || weightKg > maxWeightKg) return null;
  if (heightCm < minHeightCm || heightCm > maxHeightCm) return null;

  final heightM = heightCm / 100;
  final bmi = weightKg / (heightM * heightM);
  final classification = _classification(bmi);
  return BmiResult(value: bmi, classification: classification);
}

String _classification(double bmi) {
  if (bmi < 18.5) return 'Underweight';
  if (bmi < 25) return 'Normal';
  if (bmi < 30) return 'Overweight';
  return 'Obesity';
}
