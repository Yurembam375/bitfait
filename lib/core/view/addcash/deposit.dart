import 'package:bitfiat/core/constant/colors.dart';
import 'package:bitfiat/core/view/dashboard/widget/customButton.dart';
import 'package:bitfiat/localrepo/provider/transaction_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class Deposite extends StatefulWidget {
  const Deposite({super.key});

  @override
  State<Deposite> createState() => _DepositeState();
}

class _DepositeState extends State<Deposite> {
  late TextEditingController _networkController;
  late TextEditingController _amountController;

  @override
  void initState() {
    super.initState();
    var provider = Provider.of<TransactionProvider>(context, listen: false);

    // Initialize controllers with existing values
    _networkController = TextEditingController(text: provider.network);
    _amountController =
        TextEditingController(text: provider.depositAmount.toString());
  }

  @override
  void dispose() {
    _networkController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<TransactionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Deposit',
                  style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold)),
              SizedBox(height: 30.h),
              const Text('Currency',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500)),
              SizedBox(height: 30.h),
              Container(
                decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(10)),
                width: double.infinity,
                height: 70,
                child: const Center(
                    child: Text('USDT',
                        style: TextStyle(color: Colors.white, fontSize: 18))),
              ),
              const SizedBox(height: 70),
              const Text('Network',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextField(
                controller: _networkController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade300,
                  hintText: 'Enter Network',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 20),
              const Text('Amount',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade300,
                  hintText: 'Enter Amount',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 150),
              // Text("Avilable Balance: \$${provider.availableAmount}", style: const TextStyle(fontSize: 18)),
              //  Text("Total depoit: \$${provider.totalDepositAmount}", style: const TextStyle(fontSize: 18)),
              CustomButton(
                text: "Confirm",
                onPressed: () {
                  double amount =
                      double.tryParse(_amountController.text) ?? 0.0;
                  provider.saveDeposit(amount, _networkController.text);
                  const String upiUrl =
                      'upi://pay?pa=digital21@indianbk&pn=Audiokumbh&mc=5732&aid=uGICAgIDn98OpSw&tr=BCR2DN6T37O6DB3Q';
                  launchUrl(
                    Uri.parse(upiUrl),
                    mode: LaunchMode.externalApplication,
                  );
                },
                backgroundColor: AppColors.buttonColor,
                borderRadius: 15.0,
                textColor: Colors.white,
                fontSize: 15.0,
              ),
            ],
          ),
        ),
      ),
      // floatingActionButton: Padding(
      //   padding: const EdgeInsets.only(left: 40),
      //   child: CustomButton(
      //     text: "Confirm",
      //     onPressed: () {
      //       double amount = double.tryParse(_amountController.text) ?? 0.0;
      //       provider.saveDeposit(amount, _networkController.text);
      //     },
      //     backgroundColor: AppColors.buttonColor,
      //     borderRadius: 15.0,
      //     textColor: Colors.white,
      //     fontSize: 15.0,
      //   ),
      // ),
    );
  }
}
