import 'package:flutter/material.dart';

class DetailSectionTitle extends StatelessWidget {
  final String title;
  const DetailSectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}