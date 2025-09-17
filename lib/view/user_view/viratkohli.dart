import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ChatDetailsScreen extends StatelessWidget {
  String name;
  String img;
  ChatDetailsScreen({super.key, required this.img, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff075E55),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 15, left: 20, bottom: 5),
            child: CircleAvatar(backgroundImage: AssetImage(img)),
          ),

          Text(
            name,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(width: 40),
          SizedBox(width: 150),
          Icon(Icons.videocam, color: Colors.white),
          SizedBox(width: 30),
          Icon(Icons.call, color: Colors.white),
          SizedBox(width: 25),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),

      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1fYUJTGP_7VICM1ogQKKOLASmTGkRWfXM3g&s',
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            bottom: 10,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        prefixIcon: Icon(
                          Icons.emoji_emotions_sharp,
                          color: Colors.grey,
                        ),
                        focusColor: Colors.white,
                        filled: true,
                        hintText: 'Message',
                        hintStyle: TextStyle(color: Colors.grey),
                        suffixIcon: SizedBox(
                          width: 120,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(width: 10),

                              Icon(
                                Icons.attach_file_outlined,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 10),

                              Icon(Icons.camera_alt, color: Colors.grey),
                              SizedBox(width: 10),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 76, 175, 116),
                    child: Icon(Icons.keyboard_voice_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
