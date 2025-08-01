import 'package:flutter/material.dart';
import 'package:bitfiat/core/constant/colors.dart';
import 'package:bitfiat/core/view/dashboard/widget/customButton.dart';

import '../widget/CustomCheckboxTile.dart';

class PreferenceScreen extends StatefulWidget {
  const PreferenceScreen({super.key});

  @override
  State<PreferenceScreen> createState() => _PreferenceScreenState();
}

class _PreferenceScreenState extends State<PreferenceScreen> {
  bool isDarkMode = false;
  bool receiveNews = false;
  bool receiveUpdates = false;
  bool receiveTutorials = false;
  String? selectedOption = "all_notifications";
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
            const Text("Preferences",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            /// **Dark Mode Toggle**
            const Text("Choose Your Style",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text(
              "Switch between Dark Mode and Light Mode for a personalized trading experience.",
              style: TextStyle(color: Colors.grey),
            ),
            CustomCheckboxTile(
              title: "Dark Mode",
              value: isDarkMode,
              onChanged: (value) => setState(() => isDarkMode = value!),
            ),

            const SizedBox(height: 20),

            /// **Notifications Section**
            const Text("Notifications from us",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text(
              "Receive the latest news, updates, and industry tutorials from us.",
              style: TextStyle(color: Colors.grey),
            ),

            /// **Notification Preferences**
            CustomCheckboxTile(
              title: "News and Updates",
              description: "News about product and feature updates.",
              value: receiveNews,
              onChanged: (value) => setState(() => receiveNews = value!),
            ),
            CustomCheckboxTile(
              title: "Product Updates",
              description: "Stay informed about the latest improvements.",
              value: receiveUpdates,
              onChanged: (value) => setState(() => receiveUpdates = value!),
            ),
            CustomCheckboxTile(
              title: "Industry Tutorials",
              description: "Get expert insights and trading tips.",
              value: receiveTutorials,
              onChanged: (value) => setState(() => receiveTutorials = value!),
            ),
            const SizedBox(
              height: 20,
            ),
            const Text("Comments",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text(
              "These are notifications for comments on your posts and replies to your comments",
              style: TextStyle(color: Colors.grey),
            ),
            RadioListTile<String>(
              value: "all_notifications",
              groupValue: selectedOption,
              activeColor: Colors.grey,
              fillColor: WidgetStateProperty.all(Colors.blue),
              onChanged: (value) {
                setState(() {
                  selectedOption = value;
                });
              },
              title: const Text("Notify me for everything"),
            ),
            RadioListTile<String>(
              value: "important_only",
              groupValue: selectedOption,
              activeColor: Colors.grey,
              fillColor: WidgetStateProperty.all(Colors.blue),
              onChanged: (value) {
                setState(() {
                  selectedOption = value;
                });
              },
              title: const Text("Mentions only"),
              subtitle:
                  const Text("Only notify me if I’m mentioned in a comment."),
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
