import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shoop_app_firebase/core/style/repo.dart';

class AppFilterBar extends StatelessWidget {
  final RxString selectedFilter;
  final Color activeColor;
  final Color inactiveTextColor;

  const AppFilterBar({
    super.key,
    required this.selectedFilter,
    this.activeColor = Colors.white,
    this.inactiveTextColor = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Obx(() => Row(
        children: ["Day", "Week", "All"].map((filter) => _buildTab(filter)).toList(),
      )),
    );
  }

  Widget _buildTab(String label) {
    bool isSelected = selectedFilter.value == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => selectedFilter.value = label,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? activeColor : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)] : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? StyleRepo.green : inactiveTextColor,
            ),
          ),
        ),
      ),
    );
  }
}