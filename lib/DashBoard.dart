import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Chat.dart';
import 'package:flutter_application_1/Location.dart';
import 'package:flutter_application_1/Spotlight.dart';
import 'package:flutter_application_1/Stories.dart';
import 'package:flutter_application_1/Streak.dart';

class DashBoard extends StatefulWidget {
  const DashBoard({super.key});

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {
  var height, width;
  int index = 0;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    height = MediaQuery.of(context).size.height;
    final items = <Widget>[
      Icon(Icons.location_on_outlined, size: 30, color: Colors.white),
      Icon(Icons.chat_bubble_outline_rounded, size: 30, color: Colors.white),
      Icon(Icons.camera_alt_outlined, size: 30, color: Colors.white),
      Icon(Icons.person_search, size: 30, color: Colors.white),
      Icon(Icons.video_collection_outlined, size: 30, color: Colors.white),
    ];

    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        color: Colors.black,
        backgroundColor: Colors.transparent,
        height: 60,
        index: index,
        items: items,
        onTap: (index) => setState(() => this.index = index),
      ),
      body: index == 0
          ? Location()
          : index == 1
          ? Chat()
          : index == 2
          ? Streak()
          : index == 3
          ? Stories()
          : Spotlight(),
    );
  }
}
