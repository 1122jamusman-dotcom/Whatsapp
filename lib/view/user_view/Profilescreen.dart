import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Profilescreen extends StatelessWidget {
  String name;
  String img;
  Profilescreen({super.key, required this.name, required this.img});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('images/pic.jpg'),
            ),
            title: Text('Zeeshan'),
            subtitle: Text(
              'BUSY IN ONLINE CLASSES VITIAN',
              style: TextStyle(color: Colors.grey),
            ),
            trailing: Icon(
              Icons.qr_code_scanner_rounded,
              color: const Color.fromARGB(255, 76, 175, 127),
            ),
          ),
          ListTile(
            leading: Icon(Icons.key_sharp, color: Colors.grey),
            title: Text('Account'),
            subtitle: Text(
              'privacy,securty,change number',
              style: TextStyle(color: Colors.grey),
            ),
          ),

          ListTile(
            leading: Icon(Icons.chat_sharp, color: Colors.grey),
            title: Text('Chats'),
            subtitle: Text(
              'Theme, Wallpapers,chat history',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ListTile(
            leading: Icon(Icons.notifications, color: Colors.grey),
            title: Text('Notifications'),
            subtitle: Text(
              'Message,group & call tones',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ListTile(
            leading: Icon(Icons.data_saver_off_outlined, color: Colors.grey),
            title: Text('Storage and data'),
            subtitle: Text(
              'Network usage,auto-download',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ListTile(
            leading: Icon(Icons.help_outline, color: Colors.grey),
            title: Text('Help'),
            subtitle: Text(
              'Help centre,contact us,privacy policy',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person, color: Colors.grey),
            title: Text('Invite a friend'),
          ),
        ],
      ),
    );
  }
}
