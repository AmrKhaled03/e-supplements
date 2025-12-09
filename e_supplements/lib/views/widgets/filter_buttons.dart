import 'package:flutter/material.dart';

class FilterButtons extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const FilterButtons({
    required this.title,
    required this.onTap,
    this.isActive = false,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: isActive ? Colors.black : Colors.grey[300],
      ),
      onPressed: onTap,
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.black,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
