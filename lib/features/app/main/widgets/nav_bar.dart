import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import '../../../../core/style/repo.dart';
import '../models/destinations.dart';
import '../controller.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainPageController>();

    return Obx(
      () => Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, -4), 
            ),
          ],
        ),
        child: CurvedNavigationBar(
          backgroundColor: Colors.transparent, 
          color: StyleRepo.white, 
          buttonBackgroundColor: StyleRepo.green, 
          height: 75, 
          index: controller.destination.value.index,
          
          items: HomeDestination.values.map((destination) {
            bool isSelected = controller.destination.value == destination;
            
            return Padding(
              padding: const EdgeInsets.only(top: 8.0), 
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    destination.icon,
                    size: 26,
                    color: isSelected ? Colors.white : StyleRepo.grey.withOpacity(0.6),
                  ),
                  
                  if (!isSelected)
                    Text(
                      destination.name.tr, 
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: StyleRepo.grey.withOpacity(0.8),
                      ),
                    ),
                ],
              ),
            );
          }).toList(),
          
          onTap: (index) {
            controller.destination.value = HomeDestination.values[index];
          },
        ),
      ),
    );
  }
}