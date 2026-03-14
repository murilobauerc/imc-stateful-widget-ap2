import 'package:flutter_test/flutter_test.dart';
import 'package:imc_calculator/core/bmi_calculator.dart';
import 'package:imc_calculator/models/bmi_result.dart';

void main() {
  group('calculateBmi', () {
    group('valid inputs', () {
      test('80 kg, 175 cm returns Overweight ~26.1', () {
        final result = calculateBmi(80, 175);
        expect(result, isNotNull);
        expect(result!.value, closeTo(26.12, 0.01));
        expect(result.classification, 'Overweight');
      });

      test('underweight: 50 kg, 180 cm', () {
        final result = calculateBmi(50, 180);
        expect(result, isNotNull);
        expect(result!.value, closeTo(15.43, 0.01));
        expect(result.classification, 'Underweight');
      });

      test('normal: 70 kg, 175 cm', () {
        final result = calculateBmi(70, 175);
        expect(result, isNotNull);
        expect(result!.value, closeTo(22.86, 0.01));
        expect(result.classification, 'Normal');
      });

      test('obesity: 120 kg, 170 cm', () {
        final result = calculateBmi(120, 170);
        expect(result, isNotNull);
        expect(result!.value, closeTo(41.52, 0.01));
        expect(result.classification, 'Obesity');
      });
    });

    group('classification boundaries', () {
      test('exactly 18.5 is Normal', () {
        final result = calculateBmi(60, 180);
        expect(result, isNotNull);
        expect(result!.value, closeTo(18.52, 0.01));
        expect(result.classification, 'Normal');
      });

      test('just under 18.5 is Underweight', () {
        final result = calculateBmi(59, 180);
        expect(result, isNotNull);
        expect(result!.value, lessThan(18.5));
        expect(result.classification, 'Underweight');
      });

      test('exactly 25 is Overweight', () {
        final result = calculateBmi(81, 180);
        expect(result, isNotNull);
        expect(result!.value, closeTo(25.0, 0.01));
        expect(result.classification, 'Overweight');
      });

      test('exactly 30 is Obesity', () {
        final result = calculateBmi(97.2, 180);
        expect(result, isNotNull);
        expect(result!.value, closeTo(30.0, 0.1));
        expect(result.classification, 'Obesity');
      });
    });

    group('invalid inputs - returns null', () {
      test('zero weight returns null', () {
        expect(calculateBmi(0, 175), isNull);
      });

      test('zero height returns null', () {
        expect(calculateBmi(80, 0), isNull);
      });

      test('negative weight returns null', () {
        expect(calculateBmi(-10, 175), isNull);
      });

      test('negative height returns null', () {
        expect(calculateBmi(80, -175), isNull);
      });

      test('weight below min returns null', () {
        expect(calculateBmi(19, 175), isNull);
      });

      test('weight above max returns null', () {
        expect(calculateBmi(301, 175), isNull);
      });

      test('height below min returns null', () {
        expect(calculateBmi(80, 49), isNull);
      });

      test('height above max returns null', () {
        expect(calculateBmi(80, 251), isNull);
      });
    });
  });

  group('BmiResult', () {
    test('holds value and classification', () {
      const r = BmiResult(value: 22.5, classification: 'Normal');
      expect(r.value, 22.5);
      expect(r.classification, 'Normal');
    });
  });
}
