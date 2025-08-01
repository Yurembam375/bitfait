

// import 'package:flutter/material.dart';
// import 'package:upi_india/upi_india.dart';

// class UpiHomePage extends StatefulWidget {
//   const UpiHomePage({super.key});

//   @override
//   _UpiHomePageState createState() => _UpiHomePageState();
// }

// class _UpiHomePageState extends State<UpiHomePage> {
//   final UpiIndia _upiIndia = UpiIndia();
//   List<UpiApp>? apps;
//   Future<UpiResponse>? _transaction;

//   @override
//   void initState() {
//     super.initState();
//     fetchUpiApps();
//   }

//   void fetchUpiApps() async {
//     try {
//       List<UpiApp> availableApps = await _upiIndia.getAllUpiApps(mandatoryTransactionId: false);
//       setState(() {
//         apps = availableApps;
//       });
//     } catch (e) {
//       setState(() {
//         apps = [];
//       });
//     }
//   }

//   Future<UpiResponse> initiateTransaction(UpiApp app) async {
//     return _upiIndia.startTransaction(
//       app: app,
//       receiverUpiId: "9078600498@ybl", // Replace with a valid UPI ID
//       receiverName: 'Md Azharuddin',
//       transactionRefId: 'TestTransaction123',
//       transactionNote: 'Demo Payment',
//       amount: 1.00,
//     );
//   }

//   Widget displayUpiApps() {
//     if (apps == null) {
//       return const Center(child: CircularProgressIndicator());
//     } else if (apps!.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text("No UPI apps found.", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             ElevatedButton(onPressed: fetchUpiApps, child: const Text("Retry")),
//           ],
//         ),
//       );
//     } else {
//       return Wrap(
//         spacing: 10,
//         runSpacing: 10,
//         children: apps!.map<Widget>((UpiApp app) {
//           return GestureDetector(
//             onTap: () {
//               setState(() {
//                 _transaction = initiateTransaction(app);
//               });
//             },
//             child: Column(
//               children: [
//                 Image.memory(app.icon, height: 60, width: 60),
//                 Text(app.name),
//               ],
//             ),
//           );
//         }).toList(),
//       );
//     }
//   }

//   String handleError(dynamic error) {
//     switch (error.runtimeType) {
//       case UpiIndiaAppNotInstalledException:
//         return "Requested app is not installed.";
//       case UpiIndiaUserCancelledException:
//         return "Transaction was cancelled.";
//       case UpiIndiaNullResponseException:
//         return "No response from the UPI app.";
//       case UpiIndiaInvalidParametersException:
//         return "Invalid transaction parameters.";
//       default:
//         return "Unknown error occurred.";
//     }
//   }

//   Widget displayTransactionDetails(AsyncSnapshot<UpiResponse> snapshot) {
//     if (snapshot.connectionState == ConnectionState.done) {
//       if (snapshot.hasError) {
//         return Center(child: Text(handleError(snapshot.error), style: const TextStyle(color: Colors.red)));
//       }

//       UpiResponse response = snapshot.data!;
//       return Column(
//         children: [
//           Text("Transaction ID: ${response.transactionId ?? 'N/A'}"),
//           Text("Response Code: ${response.responseCode ?? 'N/A'}"),
//           Text("Reference ID: ${response.transactionRefId ?? 'N/A'}"),
//           Text("Status: ${response.status?.toUpperCase() ?? 'N/A'}"),
//           Text("Approval No: ${response.approvalRefNo ?? 'N/A'}"),
//         ],
//       );
//     } else {
//       return const Center(child: Text("Processing payment..."));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('UPI Payment Demo')),
//       body: Column(
//         children: [
//           Expanded(child: displayUpiApps()),
//           Expanded(
//             child: FutureBuilder(
//               future: _transaction,
//               builder: (context, snapshot) {
//                 return displayTransactionDetails(snapshot);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
