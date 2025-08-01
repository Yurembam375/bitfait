import 'package:bitfiat/core/constant/colors.dart';
import 'package:bitfiat/core/view/dashboard/widget/customButton.dart';
import 'package:bitfiat/core/view/onboarding%20screen/screenthree.dart';
import 'package:flutter/material.dart';

class Screentwo extends StatefulWidget {
  const Screentwo({super.key});

  @override
  State<Screentwo> createState() => _ScreentwoState();
} 

class _ScreentwoState extends State<Screentwo> {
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
            'assets/images/sec.png',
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
                MaterialPageRoute(builder: (context) => const Screenthree()));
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
