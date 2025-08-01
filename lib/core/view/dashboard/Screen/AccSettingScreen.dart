import 'package:flutter/material.dart';

import '../../../constant/colors.dart';
import '../widget/CustomCheckboxTile.dart';
import '../widget/customButton.dart';

class Accsettingscreen extends StatefulWidget {
  const Accsettingscreen({super.key});

  @override
  State<Accsettingscreen> createState() => _AccsettingscreenState();
}

class _AccsettingscreenState extends State<Accsettingscreen> {
  bool isDarkMode = false;
  bool receiveNews = false;
  bool receiveUpdates = false;
  bool receiveTutorials = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// **Heading**
            const Text("Account Security",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            /// **Dark Mode Toggle**
            const Text("Email address",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const Text("Account Information",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text(
              "a**n@honey.com\nIf you need to change your e-mail address ,please contact \nCustomer Service",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            const Text("Wallet address",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),

            const Text(
              "Log in with your preferred wallet address",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            const Text("Security Settings",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),

            CustomCheckboxTile(
              title: "Google Authenticator (2FA)",
              description:
                  "Use the authenticator to get verification codes for\nbetter security.",
              value: receiveNews,
              onChanged: (value) => setState(() => receiveNews = value!),
            ),
            CustomCheckboxTile(
              title: "Password",
              description: "Set unique password for better protection",
              value: receiveUpdates,
              onChanged: (value) => setState(() => receiveUpdates = value!),
            ),
          ],
        ),
      ),

      /// **Confirm Button**
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 40),
        child: CustomButton(
          text: "Confirm",
          onPressed: () {
            print("Confirm button pressed");
          },
          backgroundColor: AppColors.buttonColor,
          borderRadius: 15.0,
          textColor: Colors.white,
          fontSize: 15.0,
        ),
      ),
    );
  }
}
