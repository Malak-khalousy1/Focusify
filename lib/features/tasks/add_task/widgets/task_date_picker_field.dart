import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';

class AppBottomSheet {
  static Future<DateTime?> showDatePicker({
    required DateTime initialDate,
    Color primaryColor = const Color(0xFF5BAE75),
  }) async {
    return await Get.bottomSheet<DateTime>(
      Container(
        height: 450,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
            ),
            const Gap(20),
            const Text("Select Date", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Expanded(
              child: Theme(
                data: ThemeData.light().copyWith(
                  colorScheme: ColorScheme.light(primary: primaryColor),
                ),
                child: CalendarDatePicker(
                  initialDate: initialDate,
                  firstDate: DateTime.now().subtract(const Duration(days: 365)),
                  lastDate: DateTime(2100),
                  onDateChanged: (date) => Get.back(result: date),
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}