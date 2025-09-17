import 'package:flutter/material.dart';
import 'package:whatsapp/view/user_view/viratkohli.dart';

class ChatScreen extends StatelessWidget {
  final List data = [
    {'image': 'images/Ellipse 5(1).jpg', 'name': 'Mahesh Babu'},
    {'image': 'images/Ellipse 13.jpg', 'name': 'Virat Kohli'},
    {'image': 'images/Ellipse 14 (2).png', 'name': 'RCB'},
    {'image': 'images/Ellipse 10(2).webp', 'name': 'Balagi'},
  ];
  ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatDetailsScreen(
                          img: data[index]['image'],
                          name: data[index]['name'],
                        ),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,

                            builder: (context) {
                              return AlertDialog(
                                backgroundColor: Colors.blueGrey,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.zero,
                                ),
                                contentPadding: EdgeInsets.all(4),
                                actionsPadding: EdgeInsets.all(8),
                                content: SizedBox(
                                  height: 200,
                                  width: 200,
                                  child: Stack(
                                    children: [
                                      SizedBox(
                                        width: double.infinity,
                                        height: 200,
                                        child: Image(
                                          image: AssetImage(
                                            data[index]['image'],
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Container(
                                          width: double.infinity,
                                          height: 30,
                                          decoration: BoxDecoration(
                                            color: Colors.white.withValues(
                                              alpha: 0.4,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              data[index]['name'],
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                actions: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(Icons.comment_sharp),
                                      Icon(Icons.phone),
                                      Icon(Icons.camera_alt),
                                      Icon(Icons.info_outline),
                                    ],
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(data[index]['image']),
                        ),
                      ),
                      SizedBox(width: 20),
                      Text(
                        data[index]['name'],
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
