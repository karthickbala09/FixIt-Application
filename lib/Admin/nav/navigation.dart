import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:project1/Admin/screens/home.dart';
import 'package:project1/Admin/screens/pendingcomplients.dart';

import '../screens/adminprofile.dart';
import '../screens/completedscreen.dart';
import '../screens/newcomplients.dart';
import '../screens/Viewcomplients.dart';

class Nav extends StatefulWidget {
  const Nav({super.key});

  @override
  State<Nav> createState() => _HomeState();
}

class _HomeState extends State<Nav> {
  int currentIndex = 0;

  final List<Widget> screens = [
    const AdminMainscreen(),
    Newcomplients(),
    Pendingcomplients(), // static profile
    Completedcomplients(),
    AdminProfileDemoPage(), // static profile
// static profile

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: GNav(
            backgroundColor: Colors.white,
            activeColor: Colors.white,
            tabBackgroundColor: Colors.blue,
            gap: 8,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
            tabMargin: const EdgeInsets.all(5),
            selectedIndex: currentIndex,
            onTabChange: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            tabs: const [
              GButton(icon: Icons.home, text: "Home"),
              GButton(icon: Icons.request_page, text: "New"),
              GButton(icon: Icons.pending_actions,text: "Pending",),
              GButton(icon: Icons.done_outline_outlined,text: "Done",),
              GButton(icon: Icons.person, text: "Profile"),
            ],
          ),
        )
      ),
    );
  }
}
