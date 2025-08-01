import 'package:bitfiat/core/view/addcash/widget/OderCard.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Inrscreen extends StatefulWidget {
  const Inrscreen({super.key});

  @override
  State<Inrscreen> createState() => _InrscreenState();
}

class _InrscreenState extends State<Inrscreen> {
  void launchUPIPayment() async {
    const String upiUrl =
        'upi://pay?pa=digital21@indianbk&pn=Audiokumbh&mc=5732&aid=uGICAgIDn98OpSw&tr=BCR2DN6T37O6DB3Q';
    launchUrl(
      Uri.parse(upiUrl),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: [
                    Icon(Icons.keyboard_arrow_up),
                    Icon(Icons.keyboard_arrow_down),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      "Min",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text("0", style: TextStyle(fontSize: 20)),
                  ],
                ),
                Row(
                  children: [
                    Text("Max", style: TextStyle(fontSize: 20)),
                    SizedBox(
                      width: 10,
                    ),
                    Text("Max", style: TextStyle(fontSize: 20)),
                  ],
                ),
                Icon(
                  Icons.search,
                  color: Colors.blue,
                )
              ],
            ),
            Divider(
              color: Colors.blue[100],
            ),
            OrderCard(
              extraReward: '13',
              orderNo: '12',
              price: '12',
              youWillReceive: '12',
              onBuyPressed: () {
                launchUPIPayment();
              },
            ),
            const SizedBox(height: 20),
            OrderCard(
              extraReward: '13',
              orderNo: '12',
              price: '12',
              youWillReceive: '12',
              onBuyPressed: () {
                // Handle buy button press
                launchUPIPayment();
              },
            ),
            const SizedBox(height: 20),
            OrderCard(
              extraReward: '13',
              orderNo: '12',
              price: '12',
              youWillReceive: '12',
              onBuyPressed: () {
                // Handle buy button press
                launchUPIPayment();
              },
            ),
            const SizedBox(height: 20),
            OrderCard(
              extraReward: '13',
              orderNo: '12',
              price: '12',
              youWillReceive: '12',
              onBuyPressed: () {
                // Handle buy button press
                launchUPIPayment();
              },
            ),
            const SizedBox(height: 20),
            OrderCard(
              extraReward: '13',
              orderNo: '12',
              price: '12',
              youWillReceive: '12',
              onBuyPressed: () {
                // Handle buy button press
                launchUPIPayment();
              },
            ),
            const SizedBox(height: 20),
            OrderCard(
              extraReward: '13',
              orderNo: '12',
              price: '12',
              youWillReceive: '12',
              onBuyPressed: () {
                // Handle buy button press
                launchUPIPayment();
              },
            ),
          ],
        ),
      ),
    );
  }
}
