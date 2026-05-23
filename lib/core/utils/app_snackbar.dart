import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../style/repo.dart';

class AppSnackbar {
 
  static void success({required String title, required String message}) {
    _showSnackbar(
      title: title,
      message: message,
      backgroundColor: StyleRepo.successBg, 
      textColor: StyleRepo.successText,   
      icon: Icons.check_circle_rounded,
      iconColor: StyleRepo.successIcon,    
    );
  }


  static void error({required String title, required String message}) {
    _showSnackbar(
      title: title,
      message: message,
      backgroundColor: StyleRepo.errorBg,  
      textColor: StyleRepo.errorText,      
      icon: Icons.error_rounded,
      iconColor: StyleRepo.errorIcon,     
    );
  }
static void warning({required String title, required String message}) {
    _showSnackbar(
      title: title,
      message: message,
      backgroundColor: const Color(0xFFFFF9E7), 
      textColor: const Color(0xFF8C6D1F),       
      icon: Icons.info_outline_rounded,
      iconColor: const Color(0xFFE2B93B),      
    );
  }
 
  static void _showSnackbar({
    required String title,
    required String message,
    required Color backgroundColor,
    required Color textColor,
    required IconData icon,
    required Color iconColor,
  }) {
    Get.rawSnackbar(
      titleText: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
      messageText: Text(
        message,
        style: TextStyle(
          color: textColor.withOpacity(0.8),
          fontSize: 13,
        ),
      ),
      icon: Icon(icon, color: iconColor, size: 28),
      shouldIconPulse: false,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
      backgroundColor: backgroundColor,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      barBlur: 10,
      borderColor: iconColor.withOpacity(0.2),
      borderWidth: 1,
      leftBarIndicatorColor: iconColor,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    );
  }
}