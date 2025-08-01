import 'package:bitfiat/core/constant/colors.dart';
import 'package:bitfiat/core/view/dashboard/widget/customButton.dart';
import 'package:bitfiat/localrepo/provider/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class Widraw extends StatefulWidget {
  const Widraw({super.key});

  @override
  State<Widraw> createState() => _WidrawState();
}

class _WidrawState extends State<Widraw> {
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _verificationController = TextEditingController();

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
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Withdraw',
                  style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold)),
              SizedBox(height: 30.h),
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                width: double.infinity,
                height: 70,
                child: const Center(
                  child: Text(
                    'USDT',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 70),
              const Text('Address',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextField(
                controller: _addressController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade300,
                  hintText: 'Select Wallet address',
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(height: 2),
              ),
              const SizedBox(height: 40),
              const Text('Amount',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade300,
                  hintText: 'Enter Amount',
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(height: 2),
              ),
              const SizedBox(height: 40),
              const Text('Verification code',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              // const SizedBox(height: 20),
              TextField(
                controller: _verificationController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade300,
                  hintText: 'Enter Verification Code',
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(height: 2),
              ),

              const SizedBox(
                height: 130,
              ),
              // Text("Total widrawal: \$${provider.totalWithdrawalAmount}",
              //     style: const TextStyle(fontSize: 18)),
              // Text("Avilable Balance: \$${provider.availableAmount}",
              //     style: const TextStyle(fontSize: 18)),
              CustomButton(
                text: "Confirm",
                onPressed: () {
                  double amount =
                      double.tryParse(_amountController.text) ?? 0.0;
                  provider.saveWithdrawal(amount);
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
      //       provider.saveWithdrawal(amount);
      //       // Call provider's withdraw method
      //       // provider.withdraw(
      //       //   address: _addressController.text,
      //       //   amount: double.tryParse(_amountController.text) ?? 0,
      //       //   verificationCode: _verificationController.text,
      //       // );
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
