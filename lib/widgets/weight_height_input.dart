import 'package:flutter/material.dart';

enum InputField { weight, height }

class WeightHeightInput extends StatelessWidget {
  const WeightHeightInput({
    super.key,
    required this.weightText,
    required this.heightText,
    required this.focusedField,
    required this.onTapWeight,
    required this.onTapHeight,
    this.readOnly = false,
  });

  final String weightText;
  final String heightText;
  final InputField? focusedField;
  final VoidCallback onTapWeight;
  final VoidCallback onTapHeight;
  final bool readOnly;

  static const Color accentBlue = Color(0xFF5B9BD5);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _InputBlock(
            label: 'Your weight (kg)',
            value: weightText.isEmpty ? '0' : weightText,
            isFocused: focusedField == InputField.weight,
            onTap: readOnly ? null : onTapWeight,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _InputBlock(
            label: 'Your height (cm)',
            value: heightText.isEmpty ? '0' : heightText,
            isFocused: focusedField == InputField.height,
            onTap: readOnly ? null : onTapHeight,
          ),
        ),
      ],
    );
  }
}

class _InputBlock extends StatelessWidget {
  const _InputBlock({
    required this.label,
    required this.value,
    required this.isFocused,
    this.onTap,
  });

  final String label;
  final String value;
  final bool isFocused;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isFocused ? WeightHeightInput.accentBlue : Colors.grey.shade300,
            width: isFocused ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
