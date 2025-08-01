import 'package:flutter/material.dart';

class Forgotpasss extends StatefulWidget {
  const Forgotpasss({super.key});

  @override
  State<Forgotpasss> createState() => _ForgotpasssState();
}

class _ForgotpasssState extends State<Forgotpasss> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 70),
            child: Text(
              ' Forgot Password',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          const Padding(
            padding: EdgeInsets.only(left: 25, right: 25),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                labelText: 'Enter your Phone number',
                prefixIcon: Icon(
                    Icons.person), // Adding a phone icon before the label text
              ),
            ),
          ),
          const SizedBox(
            height: 14,
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(left: 25, right: 25, bottom: 20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFF051435), // Change the color here
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Proceed',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
