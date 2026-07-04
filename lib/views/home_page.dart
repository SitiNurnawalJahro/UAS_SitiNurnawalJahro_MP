import 'package:flutter/material.dart';
import 'menu_page.dart';
import 'map_page.dart';
import 'video_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Pecel Gen Z"),
          bottom: TabBar(
            tabs: [
              Tab(text: "Menu"),
              Tab(text: "Maps"),
              Tab(text: "Video"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            MenuPage(),
            MapPage(),
            VideoPage(),
          ],
        ),
      ),
    );
  }
}