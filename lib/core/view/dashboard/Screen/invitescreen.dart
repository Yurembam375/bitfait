import 'dart:math';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class Invitescreen extends StatefulWidget {
  const Invitescreen({super.key});


  @override
  State<Invitescreen> createState() => _InvitescreenState();
}

class _InvitescreenState extends State<Invitescreen> {

  void shareInvite() {
    String referralCode = generateReferralCode();
    String message =
        'Join Bitfiat and make payments easily! Use my referral code: $referralCode to get started.';
    Share.share(message, subject: 'Bitfiat Payment Invite');
  }

  String generateReferralCode() {
    const String chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    Random random = Random();
    return List.generate(6, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text('Refer and earn')),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 50,
          ),
          const Text(
            'Invite Your Friends to Bitfiat wallet',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 10,
          ),
          const Text(
            'Join Bitfiat wallet with friends ,earn togather',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w300),
          ),
          const SizedBox(
            height: 30,
          ),
          const Image(
            image: AssetImage('assets/images/invite.jpg'),
            height: 300,
            width: 500,
            fit: BoxFit.fitWidth,
          ),
          const SizedBox(
            height: 50,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Column(
                children: [
                  Icon(
                    Icons.copy,
                    color: Colors.blue,
                  ),
                  Text('Copy')
                ],
              ),
              const SizedBox(
                width: 80,
              ),
              GestureDetector(
                onTap: () {
                  shareInvite();
                },
                child: const Column(
                  children: [
                    Icon(
                      Icons.share,
                      color: Colors.blue,
                    ),
                    Text('Share')
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
