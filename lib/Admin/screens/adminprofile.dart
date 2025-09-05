import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project1/auth/screens/login.dart';

class AdminProfileDemoPage extends StatefulWidget {
  const AdminProfileDemoPage({super.key});

  @override
  State<AdminProfileDemoPage> createState() => _AdminProfileDemoPageState();
}

class _AdminProfileDemoPageState extends State<AdminProfileDemoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔹 Profile Avatar
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.teal,
              child: Text(
                "K", // first letter of Name
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Name (fixed)
            const Text(
              "Karthick Bala",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),

            // 🔹 ID (fixed)
            const Text(
              "ID: 12345678",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Info Cards (editable placeholder)
            Expanded(
              child: ListView(
                children: [
                  _buildInfoTile("Email", "karthick@example.com", true),
                  _buildInfoTile("Phone", "+91 9876543210", true),
                  _buildInfoTile("Department", "IT", false),
                  _buildInfoTile("Year", "3rd", false),
                  _buildInfoTile("Section", "A", false),
                ],
              ),
            ),

            // 🔹 Logout Button
            ElevatedButton.icon(
              onPressed: ()  async{
                 try{
                   await FirebaseAuth.instance.signOut();
                   Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_)=>Login()), (route) => false);
                 }
                 catch (e){
                   ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text("Logout failed: $e")),
                   );
                 }
              },
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable Info Tile for profile fields
  Widget _buildInfoTile(String title, String value, bool editable) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(value),
        trailing: editable ? const Icon(Icons.edit, color: Colors.teal) : null,
        onTap: editable
            ? () {
          // TODO: open edit dialog in future
        }
            : null,
      ),
    );
  }
}
