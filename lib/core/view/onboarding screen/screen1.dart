import 'package:bitfiat/core/constant/colors.dart';
import 'package:bitfiat/core/view/dashboard/widget/customButton.dart';
import 'package:bitfiat/core/view/onboarding%20screen/screeentwo.dart';
import 'package:flutter/material.dart';

class Screenone extends StatefulWidget {
  const Screenone({super.key});

  @override
  State<Screenone> createState() => _ScreenoneState();
}

class _ScreenoneState extends State<Screenone> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Align(
            alignment: AlignmentDirectional.center,
            child: Image.asset(
              'assets/images/Bitfiat logo 1.png',
              width: 200,
              height: 200,
            ),
          ),
          Image.asset(
            'assets/images/Group 772547081.png',
            width: 250,
            height: 200,
          ),
          Image.asset(
            'assets/images/first.png',
            width: 350,
            height: 310,
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 40),
        child: CustomButton(
          text: "Next",
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const Screentwo()));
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
