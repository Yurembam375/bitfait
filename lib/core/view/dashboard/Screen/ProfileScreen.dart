import 'package:bitfiat/core/constant/colors.dart';
import 'package:bitfiat/core/view/dashboard/Screen/AccSettingScreen.dart';
import 'package:bitfiat/core/view/dashboard/Screen/BankAccDetailScreen.dart';
import 'package:bitfiat/core/view/dashboard/Screen/EditProfileScreen.dart';
import 'package:bitfiat/core/view/dashboard/Screen/PreferenceScreen.dart';
import 'package:bitfiat/core/view/dashboard/Screen/RateScreen.dart';
import 'package:bitfiat/core/view/dashboard/Screen/SavAddScreen.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

import '../widget/customRow.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Kaiztren",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      "Kaiztren@gmail.com",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Editprofilescreen()));
                  },
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.pinkAccent[200],
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              padding: const EdgeInsets.all(10),
              //height: 142,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: HexColor("#073B6A"),
                  borderRadius: BorderRadius.circular(16)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Invite Your Friends to Fintech and Earn \nRewards Together! 🤝",
                    style: TextStyle(
                        color: HexColor('#FFF0F0'),
                        fontSize: 19,
                        letterSpacing: -0.41,
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    "You and your friends will get commissions each time they\n buy/sell crypto.",
                    style: TextStyle(
                        color: HexColor('#FFF0F0'),
                        fontSize: 12,
                        letterSpacing: -0.41,
                        fontWeight: FontWeight.w200),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            CustomRowItem(
              imagePath: "assets/images/Bank.png",
              title: "My Bank Accounts",
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const Bankaccdetailscreen()));
                print("Bank Accounts tapped");
              },
            ),
            const Divider(),
            const SizedBox(
              height: 5,
            ),
            CustomRowItem(
              imagePath: "assets/images/AddressBook.png",
              title: "My AddressBook",
              onTap: () {
                // Handle navigation or action
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const Savaddscreen()));
                print("Bank Accounts tapped");
              },
            ),
            const Divider(),
            const SizedBox(
              height: 5,
            ),
            CustomRowItem(
              imagePath: "assets/images/Gear (1).png",
              title: "Preferences",
              onTap: () {
                // Handle navigation or action
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PreferenceScreen()));
                print("Bank Accounts tapped");
              },
            ),
            const Divider(),
            const SizedBox(
              height: 5,
            ),
            CustomRowItem(
              imagePath: "assets/images/Shield.png",
              title: "Account Security",
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const Accsettingscreen()));
                // Handle navigation or action
                print("Bank Accounts tapped");
              },
            ),
            const Divider(),
            const SizedBox(
              height: 5,
            ),
            CustomRowItem(
              imagePath: "assets/images/UsersThree.png",
              title: "Community and Social Media",
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PreferenceScreen()));
                // Handle navigation or action
                print("Bank Accounts tapped");
              },
            ),
            const Divider(),
            const SizedBox(
              height: 5,
            ),
            CustomRowItem(
              imagePath: "assets/images/Star.png",
              title: "Rate Us",
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const Ratescreen()));
                // Handle navigation or action
                print("Bank Accounts tapped");
              },
            ),
            const Divider(),
            TextButton(
              onPressed: () {},
              child: const Text(
                "Sign out",
                style:
                    TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}
