import 'package:flutter/material.dart';

import '../core/bmi_calculator.dart';
import '../models/bmi_result.dart';
import '../widgets/gender_selector.dart';
import '../widgets/numeric_keypad.dart';
import '../widgets/weight_height_input.dart';
import 'categories_screen.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _weightText = '0';
  String _heightText = '0';
  Gender _gender = Gender.male;
  InputField? _focusedField = InputField.weight;
  bool _showResult = false;
  BmiResult? _result;

  void _onDigit(String digit) {
    setState(() {
      if (_focusedField == InputField.weight) {
        if (_weightText == '0') _weightText = digit;
        else _weightText += digit;
      } else {
        if (_heightText == '0') _heightText = digit;
        else _heightText += digit;
      }
    });
  }

  void _onBackspace() {
    setState(() {
      if (_focusedField == InputField.weight) {
        if (_weightText.length <= 1) _weightText = '0';
        else _weightText = _weightText.substring(0, _weightText.length - 1);
      } else {
        if (_heightText.length <= 1) _heightText = '0';
        else _heightText = _heightText.substring(0, _heightText.length - 1);
      }
    });
  }

  void _calculate() {
    final weight = double.tryParse(_weightText);
    final height = double.tryParse(_heightText);
    if (weight == null || height == null) {
      _showError('Enter valid numbers for weight and height.');
      return;
    }
    final result = calculateBmi(weight, height);
    if (result == null) {
      _showError(
        'Weight must be between ${minWeightKg} and ${maxWeightKg} kg. '
        'Height must be between $minHeightCm and $maxHeightCm cm.',
      );
      return;
    }
    setState(() {
      _result = result;
      _showResult = true;
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade700,
      ),
    );
  }

  void _calculateAgain() {
    setState(() {
      _showResult = false;
      _result = null;
    });
  }

  void _openCategories() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => const CategoriesScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () {},
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Your body',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.normal,
              ),
            ),
            const Text(
              'BMI Calculator',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.black87),
            onPressed: _openCategories,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 24),
                    GenderSelector(
                      selectedGender: _gender,
                      onChanged: (g) => setState(() => _gender = g),
                    ),
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: WeightHeightInput(
                        weightText: _weightText,
                        heightText: _heightText,
                        focusedField: _showResult ? null : _focusedField,
                        onTapWeight: () => setState(() => _focusedField = InputField.weight),
                        onTapHeight: () => setState(() => _focusedField = InputField.height),
                        readOnly: _showResult,
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (!_showResult)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: _calculate,
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF5B9BD5),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Calculate your BMI',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Your BMI',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _result!.value.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _result!.classification,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextButton(
                              onPressed: _calculateAgain,
                              child: const Text(
                                'Calculate BMI again',
                                style: TextStyle(
                                  color: Color(0xFF5B9BD5),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            if (!_showResult)
              NumericKeypad(
                onDigit: _onDigit,
                onBackspace: _onBackspace,
              ),
          ],
        ),
      ),
    );
  }
}
