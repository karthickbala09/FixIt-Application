import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project1/auth/appscreens/timeline/timelines.dart'; // ModernTimeline widget

class ProcessTracking extends StatelessWidget {
  final String complaintId; // 👈 pass this from list of complaints
  const ProcessTracking({super.key, required this.complaintId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.white)),
        backgroundColor: Colors.blueGrey,
        title: Text("Track",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection("complients")
            .doc(complaintId)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.data!.exists) {
            return Center(child: Text("Complaint not found"));
          }

          final data = snapshot.data!.data() as Map<String, dynamic>;
          final status = data["status"] ?? "New";

          // 🔹 Logic mapping Firestore status → timeline
          bool isProcessing = false;
          bool isCompleted = false;

          if (status == "Pending") {
            isProcessing = true;
          } else if (status == "Completed") {
            isProcessing = true;
            isCompleted = true;
          }

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: ListView(
              children: [
                ModernTimeline(
                    isfirst: true,
                    islast: false,
                    ispast: true,
                    text: "New"),
                ModernTimeline(
                    isfirst: false,
                    islast: false,
                    ispast: isProcessing,
                    text: "Processing"),
                ModernTimeline(
                    isfirst: false,
                    islast: true,
                    ispast: isCompleted,
                    text: "Completed"),
              ],
            ),
          );
        },
      ),
    );
  }
}
