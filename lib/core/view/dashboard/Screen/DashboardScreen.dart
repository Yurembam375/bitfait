import 'package:bitfiat/core/constant/colors.dart';
import 'package:bitfiat/core/view/addcash/addcsh.dart';
import 'package:bitfiat/core/view/dashboard/Screen/OrderScreen.dart';
import 'package:bitfiat/core/view/dashboard/Screen/ProfileScreen.dart';
import 'package:bitfiat/core/view/dashboard/Screen/StaticScreen.dart';
import 'package:bitfiat/core/view/homescreen/home%20screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}
class _DashboardScreenState extends State<DashboardScreen> {
  int selected = 0;
  bool isSelected = false;

  final List<Widget> _screens = [
    const Home(),
    const OrderScreen(),
    const Addcash(), // Add Cash Screen at index 2
    const StaticScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: StylishBottomBar(
        option: AnimatedBarOptions(
          iconStyle: IconStyle.Default,
        ),
        items: [
          BottomBarItem(
            icon: const Icon(Icons.home),
            selectedIcon: const Icon(CupertinoIcons.home),
            selectedColor: Colors.blue,
            unSelectedColor: Colors.grey,
            title: const Text('Home'),
          ),
          BottomBarItem(
            icon: const Icon(CupertinoIcons.square_list),
            selectedColor: Colors.blue,
            unSelectedColor: Colors.grey,
            title: const Text('Order'),
          ),
          BottomBarItem(
            icon: const Icon(Icons.add_circle,
                size: 30, color: Colors.blue), // FAB-like button
            selectedIcon:
                const Icon(Icons.add_circle, size: 30, color: Colors.blue),
            selectedColor: Colors.blue,
            unSelectedColor: Colors.grey,
            title: const Text('Add Cash'),
          ),
          BottomBarItem(
            icon: const Icon(CupertinoIcons.graph_square),
            selectedIcon: const Icon(CupertinoIcons.graph_square),
            selectedColor: Colors.blue,
            unSelectedColor: Colors.grey,
            title: const Text('Statistics'),
          ),
          BottomBarItem(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            selectedColor: Colors.blue,
            unSelectedColor: Colors.grey,
            title: const Text('Profile'),
          ),
        ],
        hasNotch: true,
        notchStyle: NotchStyle.circle,
        currentIndex: selected,
        onTap: (index) {
          setState(() {
            selected = index;
          });
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            selected = 2; // Switch to Add Cash Screen
          });
        },
        shape: const CircleBorder(),
        backgroundColor: AppColors.primaryColor,
        child: Center(
          child: Image.asset(
            'assets/images/add_cash.png',
            height: 40,
            color: Colors.white,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: SafeArea(
        child: _screens[selected],
      ),
    );
  }
}
