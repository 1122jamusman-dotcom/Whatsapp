import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp/view/user_view/Callscreen.dart';
import 'package:whatsapp/view/user_view/chat_screen.dart';
import 'package:whatsapp/view/user_view/status_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TabController? _tabController;
  int index = 1;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Builder(
        builder: (context) {
          // This context now has access to DefaultTabController
          _tabController ??= DefaultTabController.of(context);

          _tabController?.addListener(() {
            if (!_tabController!.indexIsChanging) {
              index = _tabController!.index;
              print("Current selected tab index: ${_tabController!.index}");
            }
          });

          return Scaffold(
            appBar: AppBar(
              backgroundColor: const Color(0xff075E55),
              title: Text(
                'Whatsapp',
                style: GoogleFonts.arima(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              actions: [
                const Icon(Icons.search, color: Colors.white),
                const SizedBox(width: 10),
                GestureDetector(
                  onTapDown: (TapDownDetails details) {
                    if (index == 1) {
                      /// chat screen
                      showMenu(
                        context: context,
                        position: RelativeRect.fromLTRB(
                          details.globalPosition.dx,
                          details.globalPosition.dy,
                          details.globalPosition.dx,
                          details.globalPosition.dy,
                        ),
                        items: const [
                          PopupMenuItem(
                            value: 'New group',
                            child: Text('New group'),
                          ),
                          PopupMenuItem(
                            value: 'New broadcast',
                            child: Text('New broadcast'),
                          ),
                          PopupMenuItem(
                            value: 'Linked devices',
                            child: Text('Linked devices'),
                          ),
                          PopupMenuItem(
                            value: 'Starred messages',
                            child: Text('Starred messages'),
                          ),
                          PopupMenuItem(
                            value: 'Payments',
                            child: Text('Payments'),
                          ),
                          PopupMenuItem(
                            value: 'Setting',
                            child: Text('Setting'),
                          ),
                        ],
                      ).then((value) {});
                    } else if (index == 2) {
                      /// status screen
                      showMenu(
                        context: context,
                        position: RelativeRect.fromLTRB(
                          details.globalPosition.dx,
                          details.globalPosition.dy,
                          details.globalPosition.dx,
                          details.globalPosition.dy,
                        ),
                        items: const [
                          PopupMenuItem(
                            value: 'Status privacy',
                            child: Text('Status privacy'),
                          ),
                          PopupMenuItem(
                            value: 'Settings',
                            child: Text('Settings'),
                          ),
                        ],
                      ).then((value) {});
                    } else if (index == 3) {
                      //  call screen
                      showMenu(
                        context: context,
                        position: RelativeRect.fromLTRB(
                          details.globalPosition.dx,
                          details.globalPosition.dy,
                          details.globalPosition.dx,
                          details.globalPosition.dy,
                        ),
                        items: const [
                          PopupMenuItem(
                            value: 'Clear call log',
                            child: Text('Clear call log'),
                          ),
                          PopupMenuItem(
                            value: 'Settings',
                            child: Text('Settings'),
                          ),
                        ],
                      ).then((value) {});
                    }
                  },
                  child: const Icon(Icons.more_vert, color: Colors.white),
                ),
              ],
              bottom: TabBar(
                tabs: [
                  InkWell(
                    onTap: () async {
                      final ImagePicker picker = ImagePicker();
                      final XFile? photo = await picker.pickImage(
                        source: ImageSource.camera,
                      );
                      if (photo != null) {
                        print('Image path: ${photo.path}');
                        // Optionally use File(photo.path) if needed
                      }
                    },
                    child: Icon(Icons.camera_alt, color: Colors.white),
                  ),
                  Text(
                    'CHATS',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'STATUS',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'CALLS',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                SizedBox(),
                ChatScreen(),
                StatusScreen(),
                Callscreen(),
              ],
            ),
          );
        },
      ),
    );
  }
}
