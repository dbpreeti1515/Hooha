import 'package:flutter/material.dart';

Widget CustomWrapClip({
  required List<String> items,
  required Function(String) onItemSelected,
}) {
  return Wrap(
    spacing: 10.0, // Horizontal space between items
    runSpacing: 10.0, // Vertical space between items
    children: items.map((item) {
      return GestureDetector(
        onTap: () => onItemSelected(item),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white),
          ),
          child: Text(
            item,
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      );
    }).toList(),
  );
}
