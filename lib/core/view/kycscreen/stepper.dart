import 'package:bitfiat/core/view/kycscreen/kyctwo.dart';
import 'package:flutter/material.dart';

class Kycone extends StatefulWidget {
  const Kycone({super.key});

  @override
  State<Kycone> createState() => _KyconeState();
}

class _KyconeState extends State<Kycone> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 150),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                '   1/2 KYC Verification',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              '    Enter the PAN card number',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
            ),
          ),
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              '      PAN is mandatory for ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              '      financial transactions in India. ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          // financial transactions in India.
          const SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 25, right: 25),
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200], // Light grey background
                border: const OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                labelText: 'PAN Card Number',
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(left: 25, right: 25, bottom: 20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const Kyctwo()));
                },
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
