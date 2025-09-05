import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:project1/auth/appscreens/mainscreen.dart';
import 'package:project1/auth/appscreens/commontrack.dart';
import 'package:project1/auth/appscreens/profile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  final List<Widget> screens = [
    const Mainscreen(),
    const StudentComplaintsScreen(),
    const StudentProfileDemoPage(), // static profile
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
            GButton(icon: Icons.track_changes, text: "Complaints"),
            GButton(icon: Icons.person, text: "Profile"),
          ],
        ),
      ),
    );
  }
}
