import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String? hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final String? suffixText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool readOnly;
  final bool enabled; 
  final VoidCallback? onTap;
  final TextInputType keyboardType;
  final int? maxLines;
  final Color primaryColor;

  const CustomTextField({
    super.key,
    required this.label,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixText,
    this.controller,
    this.validator,
    this.readOnly = false,
    this.enabled = true,
    this.onTap,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.primaryColor = const Color(0xFF5BAE75), 
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      enabled: enabled,
      onTap: onTap,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
      textInputAction: keyboardType == TextInputType.multiline 
          ? TextInputAction.newline 
          : TextInputAction.next,
      inputFormatters: keyboardType == TextInputType.number
          ? [FilteringTextInputFormatter.digitsOnly]
          : null,
      style: TextStyle(
        fontWeight: FontWeight.bold, 
        fontSize: 15,
  
        color: enabled ? Colors.black : Colors.black87,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14, fontWeight: FontWeight.normal),
        
        prefixIcon: prefixIcon != null ? _buildPrefix() : null,
        suffixText: suffixText,
        suffixIcon: suffixIcon,

        disabledBorder: _buildBorder(Colors.grey.shade300), 
        enabledBorder: _buildBorder(Colors.grey.shade400),
        focusedBorder: _buildBorder(primaryColor, width: 1.5),
        errorBorder: _buildBorder(Colors.red),
        focusedErrorBorder: _buildBorder(Colors.red, width: 1.5),
      ),
    );
  }

  Widget _buildPrefix() {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: enabled ? primaryColor : primaryColor.withOpacity(0.8),
            radius: 16,
            child: Icon(prefixIcon, color: Colors.white, size: 16),
          ),
          const Gap(10),
          Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade700 ,
              fontSize: 14, 
              fontWeight: FontWeight.w600
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder _buildBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}