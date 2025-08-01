import 'package:flutter/material.dart';

class DepositContainer extends StatelessWidget {
  final String title;
  final String value;
  final String imagePath;
  final Color? color;
  final double height;
  final double width;
  final VoidCallback onTap;

  const DepositContainer({
    super.key,
    required this.title,
    required this.value,
    required this.imagePath,
    this.color,
    this.height = 60,
    this.width = 150,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: color ?? Colors.blue[50],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: 10),
            Image.asset(
              imagePath,
              height: 40,
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(color: Colors.black),
                ),
                Text(
                  value,
                  style: const TextStyle(color: Colors.black),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
