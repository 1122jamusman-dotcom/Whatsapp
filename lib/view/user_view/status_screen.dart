// import 'package:flutter/material.dart';

// class StatusScreen extends StatelessWidget {
//   final List data = [
//     {'image': 'images/Ellipse 5(1).png', 'name': 'Mahesh Babu'},
//     {'image': 'images/Ellipse 13.png', 'name': 'Virat Kohli'},
//     {'image': 'images/Ellipse 14.png', 'name': 'RCB'},
//     {'image': 'images/Ellipse 10(2).png', 'name': 'Balagi'},
//   ];
//   StatusScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         ListTile(
//           leading: CircleAvatar(
//             backgroundImage: AssetImage('images/Ellipse 13.png'),
//           ),
//           title: Text('My Status'),
//           subtitle: Text('Tap to add status update'),
//         ),
//         Text('Viewed updates'),
//         Expanded(
//           child: ListView.builder(
//             itemCount: data.length,
//             itemBuilder: (context, index) {
//               return Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Row(
//                   children: [
//                     CircleAvatar(
//                       radius: 30,
//                       backgroundImage: AssetImage(data[index]['image']),
//                     ),
//                     SizedBox(width: 20),
//                     Text(
//                       data[index]['name'],
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';

class StatusScreen extends StatelessWidget {
  final List data = [
    {'image': 'images/Ellipse 5(1).jpg', 'name': 'Mahesh Babu'},
    {'image': 'images/Ellipse 13.jpg', 'name': 'Virat Kohli'},
    {'image': 'images/Ellipse 14 (2).png', 'name': 'RCB'},
    {'image': 'images/Ellipse 10(2).webp', 'name': 'Balagi'},
  ];
  StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: Stack(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage('images/Ellipse 14.png'),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.green,
                  child: Center(
                    child: Icon(Icons.add, size: 10, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          title: Text(
            'My status',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          subtitle: Text('Tap to add status update'),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 5, top: 13, bottom: 33),
          child: Text('Viewed Update'),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(data[index]['image']),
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
              );
            },
          ),
        ),
      ],
    );
  }
}
