import 'package:flutter/material.dart';

class BalanceCardWidget extends StatelessWidget {
  final String title;
  final String value;
  final Color bgColor;
  final Color textColor;

  const BalanceCardWidget({
    super.key,
    required this.title,
    required this.value,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 80,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: const Color.fromARGB(255, 230, 228, 228)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(color: textColor),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}