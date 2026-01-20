
import 'package:flutter/material.dart';

class InfoTile extends StatelessWidget {
  final String title;
  final String value;
  final String? unit;

  const InfoTile({super.key, required this.title, required this.value, this.unit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text('$value ${unit ?? ''}'),
      ],
    );
  }
}
