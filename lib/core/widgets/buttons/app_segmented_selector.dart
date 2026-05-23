import 'package:flutter/material.dart';

class AppChoiceSelector<T> extends StatelessWidget {
  final List<T> items;
  final T selectedItem;
  final Function(T) onSelected;
  final String Function(T) labelBuilder;
  final Color activeColor;

  const AppChoiceSelector({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onSelected,
    required this.labelBuilder,
    this.activeColor = const Color(0xFF5BAE75),
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0, 
      runSpacing: 1.0, 
      children: items.map((item) {
        final isSelected = item == selectedItem;
        return ChoiceChip(
          label: Text(labelBuilder(item)),
          selected: isSelected,
          onSelected: (_) => onSelected(item),
          selectedColor: activeColor.withOpacity(0.2),
          checkmarkColor: activeColor,
          labelStyle: TextStyle(
            color: isSelected ? activeColor : Colors.grey.shade800,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 12,
          ),
          backgroundColor: Colors.grey.shade100,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isSelected ? activeColor : Colors.transparent,
            ),
          ),
        );
      }).toList(),
    );
  }
}