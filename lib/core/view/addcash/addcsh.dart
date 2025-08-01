// import 'package:bitfiat/core/view/addcash/deposit.dart';
// import 'package:bitfiat/core/view/addcash/widget/DepositContainer.dart';
// import 'package:bitfiat/core/view/addcash/widraw.dart';
// import 'package:bitfiat/core/view/dashboard/widget/chart.dart';
// import 'package:bitfiat/localrepo/provider/transaction_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart';

// class Addcash extends StatefulWidget {
//   const Addcash({super.key});

//   @override
//   State<Addcash> createState() => _AddcashState();
// }

// class _AddcashState extends State<Addcash> {
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<TransactionProvider>(context);
//     return Scaffold(
//       body: Column(
//         children: [
//           const SizedBox(height: 50),
//           Container(
//             height: 300,
//             width: 400,
//             decoration: const BoxDecoration(color: Colors.white),
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text(
//                       'Myself',
//                       style: TextStyle(fontSize: 30),
//                     ),
//                     Image.asset(
//                       'assets/images/profile.png',
//                       height: 40.h,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 const SizedBox(height: 20),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     DepositContainer(
//                       title: 'Deposit',
//                       value: provider.totalDepositAmount.toStringAsFixed(2),
//                       imagePath: 'assets/images/Icon.png',
//                       onTap: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => const Deposite()));
//                       },
//                     ),
//                     DepositContainer(
//                       title: 'Withdraw',
//                       value: provider.totalWithdrawalAmount.toStringAsFixed(2),
//                       imagePath: 'assets/images/Icon-1.png',
//                       onTap: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => const Widraw()));
//                       },
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     DepositContainer(
//                       title: 'Sell',
//                       value: provider.sellAmount.toStringAsFixed(2),
//                       imagePath: 'assets/images/f.png',
//                       onTap: () {},
//                     ),
//                     DepositContainer(
//                       title: 'Commission',
//                       value: "${provider.commissionRate}%",
//                       imagePath: 'assets/images/Group 8947.png',
//                       onTap: () {},
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 10),
//           Image.asset('assets/images/Group 8943.png', height: 100.h),
//           const SizedBox(height: 15),
//           Row(
//             children: [
//               const SizedBox(width: 20),
//               Image.asset('assets/images/Group 1388.png', height: 70.h),
//               const SizedBox(width: 40),
//               Image.asset('assets/images/Group 1389.png', height: 70.h),
//             ],
//           ),
//           // const Chart(isShowingMainData:true )
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:url_launcher/url_launcher.dart';

class Addcash extends StatefulWidget {
  const Addcash({super.key});

  @override
  State<Addcash> createState() => _AddcashState();
}

class _AddcashState extends State<Addcash> {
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
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 160,
            width: 500,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                TextButton(
                  onPressed: () {
                    launchUPIPayment();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        'assets/images/image 20.png',
                        height: 50.h,
                      ),
                      const Column(
                        children: [
                          Text('raz*@sbi'),
                          Text('UPI details'),
                          Text('Click here to pay via UPI'),
                          Text(
                            'DETAILS',
                            style: TextStyle(color: Colors.blue),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
