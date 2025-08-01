import 'package:bitfiat/core/view/kycscreen/stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class ForgotOtp extends StatefulWidget {
  const ForgotOtp({super.key});

  @override
  State<ForgotOtp> createState() => _ForgotOtpState();
}

class _ForgotOtpState extends State<ForgotOtp> {
  String otpCode = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 200,
            ),
            const Text(
              'Verify phone number',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Please enter the 4-digit code sent to 90897867 through SMS.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            OtpTextField(
              numberOfFields: 4,
              borderColor: Colors.blue,
              focusedBorderColor: Colors.blueAccent,
              showFieldAsBox: false,
              fieldWidth: 40,
              onCodeChanged: (String code) {},
              onSubmit: (String verificationCode) {
                setState(() {
                  otpCode = verificationCode;
                });
              },
            ),
            const SizedBox(
              height: 40,
            ),
            const Align(
              alignment: AlignmentDirectional.center,
              child: Text('Didn’t receive a OTP?  Resend SMS'),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50, // Increase the height of the button
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(
                      0xFF051435), // Set the background color to blue
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(10), // Change the border radius
                  ),
                ),
                onPressed: () {
                    Navigator.push(context,
                MaterialPageRoute(builder: (context) => const Kycone()));
                  // Handle OTP verification
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(content: Text('Entered OTP: $otpCode')),
                  // );
                },
                child: const Text(
                  'Verify number',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
                'By continuing you’re indicating that you accept our Terms of Use and our Privacy Policy')
          ],
        ),
      ),
    );
  }
}
