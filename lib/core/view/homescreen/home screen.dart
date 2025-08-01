import 'package:bitfiat/core/view/addcash/sell_screen.dart';
import 'package:bitfiat/core/view/addcash/mywallwt.dart';
import 'package:bitfiat/core/view/addcash/widget/InfoCard.dart';
import 'package:bitfiat/core/view/dashboard/Screen/invitescreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/profile.png',
                          height: 50.w,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Kaiz, have',
                              style: TextStyle(
                                  fontSize: 16.sp, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'a nice day',
                              style: TextStyle(fontSize: 14.sp),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Walletmy()));
                          },
                          child: Image.asset(
                            'assets/images/solar_wallet-bold-duotone.png',
                            height: 30.h,
                            color: Colors.black,
                          ),
                        ),
                        // SizedBox(width: 20.w),
                        Image.asset(
                          'assets/images/bell.png',
                          height: 30.h,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 30.h),

                /// Card Container with Two Sections
                Container(
                  width: 350.w,
                  height: 240.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[300], // Background color
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        flex:
                            3, // First section takes 3 parts (30% of total height)
                        child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF1682C3),
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(10.r)),
                            ),
                            alignment: Alignment.center,
                            child: Row(
                              children: [
                                const SizedBox(
                                  width: 30,
                                ),
                                Text(
                                  'Todays profit',
                                  style: TextStyle(
                                    color: Colors.white,
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                      ),
                                ),
                                SizedBox(width: 70.w),
                                Text(
                                  '       \$99384',
                                  style: TextStyle(
                                      fontSize: 22.sp,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            )),
                      ),
                      Expanded(
                        flex:
                            7, // Second section takes 7 parts (70% of total height)
                        child: Container(
                            color: const Color(0xFFEBF7FF),
                            alignment: Alignment.center,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 20),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const SellScreen()));
                                        },
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              'assets/images/co.png',
                                              height: 50.h,
                                            ),
                                            const SizedBox(
                                              height: 10,
                                            ),
                                            const Text("Buy")
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          const Invitescreen()));
                                            },
                                            child: Image.asset(
                                              'assets/images/invite.png',
                                              height: 50.h,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          const Text("Invite")
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          Image.asset(
                                            'assets/images/Icon (2).png',
                                            height: 50.h,
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          const Text("Buy History")
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          Image.asset(
                                            'assets/images/Group 1171275153.png',
                                            height: 50.h,
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          const Text("Sell History")
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 24,
                                ),
                                Row(
                                  children: [
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF1782C6),
                                        minimumSize: Size(
                                            100.w, 40.h), // Increased width
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              12.r), // Changed border radius
                                        ),
                                      ),
                                      child: const Text(
                                        'Total withdraw',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                    //  assets/images/Grid.png
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Image.asset(
                                      'assets/images/Grid.png',
                                      height: 50.h,
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Image.asset(
                                      'assets/images/Frame 8915.png',
                                      height: 50.h,
                                    ),
                                  ],
                                )
                              ],
                            )),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InfoCard(
                      imagePath: "assets/images/Padding.png",
                      title: "In Transaction",
                      value: "0",
                    ),
                    InfoCard(
                      imagePath: "assets/images/Padding (1).png",
                      title: "Today Deal",
                      value: "0",
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InfoCard(
                      imagePath: "assets/images/Padding (2).png",
                      title: "Today Times",
                      value: "0",
                    ),
                    InfoCard(
                      imagePath: "assets/images/Padding (3).png",
                      title: "Today Success",
                      value: "0",
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Transactions',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15.sp),
                    ),
                    ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1782C6),
                        ),
                        child: const Text(
                          'view all',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        )),
                  ],
                ),
                //Frame 8921
                Image.asset(
                  'assets/images/Frame 8921.png',
                  height: 80.h,
                  width: 400.w,
                ),
                SizedBox(
                  height: 15.h,
                ),

                Image.asset(
                  'assets/images/Frame 8921.png',
                  height: 80.h,
                  width: 400.w,
                ),
                SizedBox(
                  height: 1.h,
                ),

                Image.asset(
                  'assets/images/Frame 8921.png',
                  height: 80.h,
                  width: 400.w,
                ),
                SizedBox(
                  height: 10.h,
                ),

                Image.asset(
                  'assets/images/Frame 8921.png',
                  height: 80.h,
                  width: 400.w,
                ),
                SizedBox(
                  height: 10.h,
                ),

                Image.asset(
                  'assets/images/Frame 8921.png',
                  height: 80.h,
                  width: 400.w,
                ),
                SizedBox(
                  height: 15.h,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
