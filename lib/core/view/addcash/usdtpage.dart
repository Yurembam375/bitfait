import 'package:flutter/material.dart';

class Ustdscreen extends StatefulWidget {
  const Ustdscreen({super.key});

  @override
  State<Ustdscreen> createState() => _UstdscreenState();
}

class _UstdscreenState extends State<Ustdscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Add padding for better spacing
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 40,
              decoration: const BoxDecoration(
                color: Colors.blueGrey,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.sticky_note_2_sharp),
                  Text('Please enter the value you want to buy'),
                ],
              ),
            ),

             const SizedBox(height:60), // Space between container and image
            Center(
              child: Image.asset(
                'assets/images/download.png', // Replace with your actual image path
                width: 200, // Adjust size as needed
                height: 200,
              ),
            ),
             const Align(alignment: AlignmentDirectional.center,
              child: Text('Send only USDT to this number',style: TextStyle(color: Colors.blue,
              fontSize: 10))),

            const SizedBox(height: 10), // Space between image and divider
            const Divider(
              color: Colors.black,
              thickness: 1.5,
            ),

            const SizedBox(height: 10), // Space before Wallet Address field
            SizedBox(
              height: 60, // Adjust height as needed
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Wallet Address",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8), // Optional rounded corners
                    borderSide: BorderSide.none, // Removes default border
                  ),
                  filled: true, // Adds background color
                  fillColor: Colors.grey[200], // Light grey background
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18), // Adjust padding
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () {
                      // Add copy functionality
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30), // Space before Network field
            SizedBox(
              height: 60,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Network",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.network_ping_rounded),
                    onPressed: () {
                      // Add copy functionality
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 100), // Space before buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Add save image functionality
                  },
                  icon: const Icon(Icons.save,color: Colors.black,),
                  label: const Text("Save Image",style: TextStyle(
                    color: Colors.black
                  ),),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // Add copy address functionality
                  },
                  icon: const Icon(Icons.copy,color: Colors.black),
                  label: const Text("Copy Address",style: TextStyle(
                    color: Colors.black
                  ),),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
