import 'dart:developer';
import 'package:bitfiat/core/provider/authProvider.dart';
import 'package:bitfiat/core/view/authentication/verifyphonenumber.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Otpone extends StatefulWidget {
  const Otpone({super.key});

  @override
  State<Otpone> createState() => _OtponeState();
}

class _OtponeState extends State<Otpone> {
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 70),
              const Text(
                'Hi There!👋',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text('Welcome back, sign in to your account'),
              ),
              const SizedBox(height: 50),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  labelText: 'Phone number',
                  prefixIcon: Icon(Icons.phone),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: authProvider.isLoading
                      ? null
                      : () async {
                          String phoneNumber =
                              '+91${phoneController.text.trim()}';
                          if (phoneController.text.trim().length < 10) {
                            log("Invalid phone number.");
                            return;
                          }

                          await authProvider.sendOtp(phoneNumber);
                          if (authProvider.errorMessage.isEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Verifynum(
                                  verificationId: authProvider.verificationId,
                                  phNo: phoneNumber.toString(),
                                ),
                              ),
                            );
                          } else {
                            log(authProvider.errorMessage);
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color(0xFF051435),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                  child: authProvider.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Get OTP'),
                ),
              ),
              const SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Don\'t have an account? '),
                  Text(
                    'Sign Up',
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Expanded(child: Divider(color: Colors.black)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('OR'),
                  ),
                  Expanded(child: Divider(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 20),
              _buildSocialLoginButton(
                  'assets/images/telegram.png', 'Sign in with Telegram'),
              const SizedBox(height: 10),
              _buildSocialLoginButton(
                  'assets/images/devicon_google.png', 'Sign in with Google'),
              const SizedBox(height: 10),
              _buildSocialLoginButton(
                  'assets/images/ic_baseline-apple.png', 'Sign in with Apple'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLoginButton(String assetPath, String text) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            assetPath,
            height: 20,
            width: 20,
          ),
          const SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }
}
