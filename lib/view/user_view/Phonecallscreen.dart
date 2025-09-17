import 'package:flutter/material.dart';

class PhoneCallScreen extends StatelessWidget {
  final String img;
  final String name;

  const PhoneCallScreen({super.key, required this.img, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff075E55), // WhatsApp green
      body: SafeArea(
        child: Column(
          children: [
            // Top content: Avatar, name, "Ringing"
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(radius: 50, backgroundImage: AssetImage(img)),
                    const SizedBox(height: 20),
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Ringing",
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom control panel
            Container(
              height: 100,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 14, 70, 68),
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              child: Column(
                children: [
                  const Icon(Icons.keyboard_arrow_up, color: Colors.white),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Speaker
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.volume_up, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.videocam_outlined,
                          color: Colors.white,
                        ),
                      ),
                      // Mute mic
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.mic_off, color: Colors.white),
                      ),

                      // End Call button
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.call_end, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
