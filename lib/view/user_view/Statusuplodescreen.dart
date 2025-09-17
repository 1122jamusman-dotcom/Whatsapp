import 'package:flutter/material.dart';

class Statusuplodescreen extends StatefulWidget {
  Statusuplodescreen({super.key});

  @override
  State<Statusuplodescreen> createState() => _StatusuplodescreenState();
}

class _StatusuplodescreenState extends State<Statusuplodescreen> {
  String selectedGender = "Not Selected";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, top: 10),
            child: Text(
              'Who can see my status updates',
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30, top: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Radio(
                      activeColor: Colors.green,
                      value: 'My contacts',
                      groupValue: selectedGender,
                      onChanged: (value) {
                        setState(() {
                          selectedGender = value!;
                        });
                      },
                    ),
                    Text('My contacts'),
                  ],
                ),
                Row(
                  children: [
                    Radio(
                      activeColor: Colors.green,
                      value: 'My contacts except...',
                      groupValue: selectedGender,
                      onChanged: (value) {
                        setState(() {
                          selectedGender = value!;
                        });
                      },
                    ),
                    Text('My contacts except...'),
                    SizedBox(height: 50),
                  ],
                ),
                Row(
                  children: [
                    Radio(
                      activeColor: Colors.green,
                      value: 'Only share with...',
                      groupValue: selectedGender,
                      onChanged: (value) {
                        setState(() {
                          selectedGender = value!;
                        });
                      },
                    ),
                    Text('Only share with...'),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20, right: 100),
                  child: Text(
                    'Changes to your privacy setting wont\'t status updates that you\'ve sent already',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
