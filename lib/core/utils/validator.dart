import 'package:get/get.dart';

abstract class Validator {
  static String? notNull(dynamic value) {
    if (value == null || (value is String && value.trim().isEmpty)) {
      //TODO - translate

      return "This Field is Required";
    }
    return null;
  }

  static String? validateEmail(String? value) {
    String? error = notNull(value);
    if (error != null) return error;

    if (!GetUtils.isEmail(value!)) {
      //TODO - translate
      return "Invalid email address";
    }
    return null;
  }
}
