import 'package:bitfiat/core/constant/colors.dart';
import 'package:bitfiat/core/view/authentication/otpone.dart';
import 'package:bitfiat/core/view/dashboard/widget/customButton.dart';
import 'package:flutter/material.dart';

class Screenthree extends StatefulWidget {
  const Screenthree({super.key});

  @override
  State<Screenthree> createState() => _ScreenthreeState();
}

class _ScreenthreeState extends State<Screenthree> {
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
            'assets/images/OBJECTS.png',
            width: 250,
            height: 200,
          ),
          Image.asset(
            'assets/images/Frame 8888.png',
            width: 350,
            height: 310,
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 40),
        child: CustomButton(
          text: "Let’s Get Started",
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const Otpone()));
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
