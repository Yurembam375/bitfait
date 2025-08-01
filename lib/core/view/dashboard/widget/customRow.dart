import 'package:flutter/material.dart';

class CustomRowItem extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onTap;

  const CustomRowItem({
    super.key,
    required this.imagePath,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                imagePath,
                height: 40,
              ),
              const SizedBox(width: 5),
              Text(title),
            ],
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}
