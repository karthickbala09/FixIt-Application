import 'package:flutter/material.dart';

class StudentProfileScreen extends StatelessWidget {
  // Dummy data — In real app, this will come from backend or provider
  final String name = "John Doe";
  final String email = "john.doe@student.university.edu";
  final String rollNumber = "2024IT123";
  final String department = "Information Technology";
  final String year = "3rd Year";
  final String section = "B";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),

              // Details
              buildInfoTile(Icons.person, "Name", name),
              buildInfoTile(Icons.email, "Email", email),
              buildInfoTile(Icons.confirmation_number, "Roll Number", rollNumber),
              buildInfoTile(Icons.school, "Department", department),
              buildInfoTile(Icons.calendar_today, "Year", year),
              buildInfoTile(Icons.group, "Section", section),

              Spacer(),

              // Logout Button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () {
                  // Add logout logic here

                },
                icon: Icon(Icons.logout),
                label: Text("Logout"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoTile(IconData icon, String title, String value) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(value, style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
