import 'package:bitfiat/core/view/addcash/INRScreen.dart';
import 'package:bitfiat/core/view/addcash/usdtpage.dart';
import 'package:flutter/material.dart';

class SellScreen extends StatelessWidget {
  const SellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        initialIndex: 1,
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: const Text(
              'BUY',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 26,
                  fontWeight: FontWeight.bold),
            ),
            bottom: const TabBar(
              indicatorColor: Colors.blue,
              labelStyle: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue),
              dividerColor: Colors.blueAccent,
              tabs: <Widget>[
                Tab(text: 'INR+more'),
                Tab(text: 'INR'),
                Tab(text: 'USDT'),
              ],
            ),
          ),
          body: const TabBarView(
            children: <Widget>[
              Inrscreen(),
              Inrscreen(),
              Ustdscreen(),
            ],
          ),
        ),
      ),
    );
  }
}
