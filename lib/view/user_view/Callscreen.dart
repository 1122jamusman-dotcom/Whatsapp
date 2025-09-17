import 'package:flutter/material.dart';
import 'package:whatsapp/view/user_view/Phonecallscreen.dart';

class Callscreen extends StatelessWidget {
  final List data = [
    {'image': 'images/Ellipse 5(1).jpg', 'name': 'Mahesh Babu'},
    {'image': 'images/Ellipse 13.jpg', 'name': 'Virat Kohli'},
    {'image': 'images/Ellipse 14 (2).png', 'name': 'RCB'},
    {'image': 'images/Ellipse 10(2).webp', 'name': 'Balagi'},
  ];
  Callscreen({super.key});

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
                child: ListTile(
                  leading: CircleAvatar(
                    // radius: 50,
                    backgroundImage: AssetImage(data[index]['image']),
                  ),

                  title: Text(
                    data[index]['name'],
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  trailing: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PhoneCallScreen(
                            img: data[index]['image'],
                            name: data[index]['name'],
                          ),
                        ),
                      );
                    },

                    child: Icon(Icons.phone),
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
