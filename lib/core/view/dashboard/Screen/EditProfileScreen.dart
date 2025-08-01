import 'package:bitfiat/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

import '../widget/customButton.dart';

class Editprofilescreen extends StatelessWidget {
  const Editprofilescreen({super.key});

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
              "Edit Account",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors
                            .blue, // Change this to your preferred border color
                        width: 4, // Adjust the border thickness
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 70,
                      backgroundColor: Colors
                          .white, // Optional: Set a background color if needed
                      child: Image.asset("assets/images/Frame 38.png"),
                    ),
                  ),
                  const Positioned(
                    bottom: 7,
                    right: 10,
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.blue,
                      child: Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Text(
              "Name",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: HexColor("#F1F1F1"),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(10), // Adjust the radius as needed
                  borderSide: BorderSide.none, // Removes the default border
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const Text(
              "Email",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: HexColor("#F1F1F1"),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(10), // Adjust the radius as needed
                  borderSide: BorderSide.none, // Removes the default border
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const Text(
              "Mobile Number",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: HexColor("#F1F1F1"),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(10), // Adjust the radius as needed
                  borderSide: BorderSide.none, // Removes the default border
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 40),
        child: CustomButton(
          text: "Confirm",
          onPressed: () {
            print("Confirm button pressed");
          },
          backgroundColor: AppColors.buttonColor,
          borderRadius: 15.0, // Customize if needed
          textColor: Colors.white,
          fontSize: 15.0,
        ),
      ),
    );
  }
}
