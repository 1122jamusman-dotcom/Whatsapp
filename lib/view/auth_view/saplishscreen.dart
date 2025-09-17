import 'package:flutter/material.dart';

class Saplishscreen extends StatelessWidget {
  const Saplishscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 190),

          Center(child: Image.asset('images/image 1.png')),
          SizedBox(height: 250),
          Image.asset('images/image 2.png'),
        ],
      ),
    );
  }
}
