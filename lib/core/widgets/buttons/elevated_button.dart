import 'package:flutter/material.dart';

class AppElevatedButton extends StatefulWidget {
  final Future<void> Function()? onPressed; 
  final String text; 
  final Color? backgroundColor;
  final Color textColor;
  final double height;
  final double borderRadius;

  const AppElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor = const Color(0xFF5BAE75), 
    this.textColor = Colors.white,
    this.height = 55,
    this.borderRadius = 30,
  });

  @override
  State<AppElevatedButton> createState() => _AppElevatedButtonState();
}

class _AppElevatedButtonState extends State<AppElevatedButton> {
  bool _isLoading = false;

  Future<void> _handlePressed() async {
    if (widget.onPressed == null || _isLoading) return;

    setState(() => _isLoading = true);
    
    try {
      await widget.onPressed!();
    } finally {
  
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, 
      height: widget.height,
      child: ElevatedButton(
        onPressed: widget.onPressed == null ? null : _handlePressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: widget.backgroundColor,
          foregroundColor: widget.textColor,
          disabledBackgroundColor: Colors.grey.shade300,
          elevation: 4,
          shadowColor: widget.backgroundColor?.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
        ),
        child: _isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: widget.textColor,
                ),
              )
            : Text(
                widget.text,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
      ),
    );
  }
}