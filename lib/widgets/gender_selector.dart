import 'package:flutter/material.dart';

enum Gender { male, female }

class GenderSelector extends StatelessWidget {
  const GenderSelector({
    super.key,
    required this.selectedGender,
    required this.onChanged,
  });

  final Gender selectedGender;
  final ValueChanged<Gender> onChanged;

  static const Color selectedColor = Color(0xFF5B9BD5);
  static const Color unselectedColor = Color(0xFFE0E0E0);
  static const Color unselectedIconColor = Color(0xFF9E9E9E);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _GenderChip(
          gender: Gender.male,
          label: 'Male',
          isSelected: selectedGender == Gender.male,
          onTap: () => onChanged(Gender.male),
        ),
        const SizedBox(width: 24),
        _GenderChip(
          gender: Gender.female,
          label: 'Female',
          isSelected: selectedGender == Gender.female,
          onTap: () => onChanged(Gender.female),
        ),
      ],
    );
  }
}

class _GenderChip extends StatelessWidget {
  const _GenderChip({
    required this.gender,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final Gender gender;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: isSelected ? GenderSelector.selectedColor : GenderSelector.unselectedColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              gender == Gender.male ? Icons.male : Icons.female,
              size: 44,
              color: isSelected ? Colors.white : GenderSelector.unselectedIconColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: isSelected ? Colors.black87 : Colors.grey,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
