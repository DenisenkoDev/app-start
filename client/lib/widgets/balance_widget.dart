import 'package:flutter/material.dart';

class BalanceItemWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const BalanceItemWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          subtitle,
          style: const TextStyle(color: Colors.red),
        ),
      ],
    );
  }
}
