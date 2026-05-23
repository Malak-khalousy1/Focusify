import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../core/style/repo.dart';

class DescriptionDisplayBox extends StatelessWidget {
  final String? description;
  const DescriptionDisplayBox({super.key, this.description});

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 150),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: StyleRepo.softGrey, 
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: StyleRepo.borderGrey), 
        ),
        child: Text(
          description ?? "No description.",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}