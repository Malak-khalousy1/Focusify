import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:shoop_app_firebase/core/style/repo.dart';

class AppEmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onActionPressed;
  final String? actionLabel;

  const AppEmptyState({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.event_available_rounded,
    this.onActionPressed,
    this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildAnimatedIcon(),
            const Gap(30),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Gap(10),
            Text(subtitle, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.5)),
            if (onActionPressed != null) ...[
              const Gap(40),
              _buildActionButton(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedIcon() {
    return Container(
      width: 140, height: 140,
      decoration: BoxDecoration(color: StyleRepo.green.withOpacity(0.05), shape: BoxShape.circle),
      child: Icon(icon, size: 70, color: StyleRepo.green),
    );
  }

  Widget _buildActionButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onActionPressed,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(actionLabel ?? "Create New" ,style:  TextStyle(fontSize: 14, color: Colors.white, height: 1.5),),
        style: ElevatedButton.styleFrom(
          backgroundColor: StyleRepo.green,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }
}