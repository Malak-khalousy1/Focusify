import 'package:flutter/material.dart';
import 'custom_text_field.dart';

class AppDatePickerField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback? onTap;
  final bool enabled;
  final IconData icon;

  const AppDatePickerField({
    super.key,
    required this.label,
    required this.value,
    this.onTap,
    this.enabled = true,
    this.icon = Icons.calendar_month_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController(text: value);

    return CustomTextField(
      label: label,
      prefixIcon: icon,
      controller: textController,
      readOnly: true,
      enabled: enabled,
      onTap: enabled ? onTap : null,
    );
  }
}
