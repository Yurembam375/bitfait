import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String value;
  final Color backgroundColor;
  final double height;
  final double width;

  const InfoCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.value,
    this.backgroundColor = const Color(0xFFEBF7FF),
    this.height = 158,
    this.width = 157,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Image.asset(imagePath, height: 90),
          Text(
            title,
            style: const TextStyle(fontSize: 18),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
