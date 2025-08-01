import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';


import '../../../constant/colors.dart';
import '../widget/customButton.dart';

class Ratescreen extends StatelessWidget {
  const Ratescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: const Icon(
          Icons.arrow_back_ios,
          color: Colors.black,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Rate us",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              height: 20,
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("Rate Our App!",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text(
              "Help us improve our tool to best suit your needs by rating us\nhere!",
              maxLines: 2,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(
              height: 10,
            ),
            RatingBar(
              filledIcon: Icons.star,
              emptyIcon: Icons.star_border,
              onRatingChanged: (value) => debugPrint('$value'),
              initialRating: 3,
              alignment: Alignment.center,
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              "Can you tell us more?",
              maxLines: 2,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(
              height: 160, // Adjust height as needed
              width: double.infinity, // Takes full width
              child: TextField(
                expands: true,
                maxLines: null, // Makes it expandable inside SizedBox
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            )
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 40),
        child: CustomButton(
          text: "Confirm",
          onPressed: () {},
          backgroundColor: AppColors.buttonColor,
          borderRadius: 15.0, // Customize if needed
          textColor: Colors.white,
          fontSize: 15.0,
        ),
      ),
    );
  }
}
