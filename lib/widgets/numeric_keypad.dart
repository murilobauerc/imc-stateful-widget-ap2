import 'package:flutter/material.dart';

class NumericKeypad extends StatelessWidget {
  const NumericKeypad({
    super.key,
    required this.onDigit,
    required this.onBackspace,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  static const Color keyBackground = Color(0xFF424242);
  static const Color keyForeground = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF303030),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _key('1'),
              _key('2'),
              _key('3'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _key('4'),
              _key('5'),
              _key('6'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _key('7'),
              _key('8'),
              _key('9'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 72, height: 56),
              _key('0'),
              _backspaceKey(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _key(String digit) {
    return SizedBox(
      width: 72,
      height: 56,
      child: Material(
        color: keyBackground,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () => onDigit(digit),
          borderRadius: BorderRadius.circular(8),
          child: Center(
            child: Text(
              digit,
              style: const TextStyle(
                fontSize: 24,
                color: keyForeground,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _backspaceKey() {
    return SizedBox(
      width: 72,
      height: 56,
      child: Material(
        color: keyBackground,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onBackspace,
          borderRadius: BorderRadius.circular(8),
          child: const Center(
            child: Icon(Icons.backspace_outlined, color: keyForeground, size: 28),
          ),
        ),
      ),
    );
  }
}
