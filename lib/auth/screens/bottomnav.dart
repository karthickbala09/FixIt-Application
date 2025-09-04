import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:project1/auth/appscreens/commontrack.dart';
import 'package:project1/auth/appscreens/profile.dart';
import 'package:project1/auth/screens/Register.dart';
import 'package:project1/auth/screens/login.dart';
import '../appscreens/mainscreen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0; // fixed naming convention

  // Typed list of widgets for pages
  final List<Widget> screens = [
    Mainscreen(),
    Commontrack(),
    StudentProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: screens[currentIndex], // show selected screen

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: GNav(
          backgroundColor: Colors.white,
          activeColor: Colors.white,
          tabBackgroundColor: Colors.blue,
          gap: 8,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          tabMargin: const EdgeInsets.all(5),
          onTabChange: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          tabs: const [
            GButton(icon: Icons.home, text: "Home"),
            GButton(icon: Icons.track_changes, text: "Comp"),
            GButton(icon: Icons.person, text: "Profile"),
          ],
        ),
      ),
    );
  }
}
