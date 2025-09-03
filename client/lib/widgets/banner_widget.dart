import 'package:client/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BannerWidget extends StatelessWidget {
  final String title;
  final String? value;
  final Color backgroundColor;
  final Color textColor;
  final double width;

  const BannerWidget({
    super.key,
    required this.title,
    this.value,
    required this.backgroundColor,
    required this.textColor,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
          ),
          Flexible(
            child: Text(
              value ?? 'не указано',
              style: TextStyle(
                color: AppColors.getAccent(context),
                fontStyle: FontStyle.italic,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
