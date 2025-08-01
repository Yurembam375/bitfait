import 'package:flutter/material.dart';
import '../../../constant/colors.dart';
import '../widget/TansectionTile.dart';

class Transectionscreen extends StatelessWidget {
  const Transectionscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: const Icon(
          Icons.arrow_back_ios,
          color: Colors.black,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Image.asset(
              "assets/images/Vector (35).png",
              height: 20,
            ),
          )
        ],
      ),
      backgroundColor: AppColors.backgroundColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              "Transaction History",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: RichText(
                text: TextSpan(
              children: [
                const TextSpan(
                  text:
                      "Receiving crypto from other wallets/ exchanges require up to\n30 minutes.",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey),
                ),
                TextSpan(
                  text: 'Read More',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColor),
                )
              ],
            )),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            color: Colors.grey[200],
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: const Text(
              "16 January 2024",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          const TransactionTile(
            imagePath: "assets/images/Vector (36).png",
            title: "Sale (BTC)",
            time: "00:55 AM",
            amount: "+ Rp 15.000",
            amountColor: Colors.green,
            btcValue: "BTC 0,00005671",
          ),
          const TransactionTile(
            imagePath: "assets/images/Vector (36).png",
            title: "Purchase (BTC)",
            time: "00:55 AM",
            amount: "+ BTC 0,00009373",
            amountColor: Colors.green,
            btcValue: "Rp 25.000",
          ),
          const TransactionTile( 
            imagePath: "assets/images/Vector (37).png",
            title: "Deposit (IDR)",
            time: "00:55 AM",
            amount: "+ Rp 15.000",
            amountColor: Colors.green,
            btcValue: "BTC 0,00005671",
          ),
          const TransactionTile(
            imagePath: "assets/images/Vector (36).png",
            title: "Sale (BTC)",
            time: "00:55 AM",
            amount: "+ Rp 15.000",
            amountColor: Colors.green,
            btcValue: "BTC 0,00005671",
          ),
          const TransactionTile(
            imagePath: "assets/images/Vector (36).png",
            title: "Sale (BTC)",
            time: "00:55 AM",
            amount: "+ Rp 15.000",
            amountColor: Colors.green,
            btcValue: "BTC 0,00005671",
          ),
        ],
      ),
    );
  }
}
