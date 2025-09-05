import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project1/auth/appscreens/processtracking.dart';


class StudentComplaintsScreen extends StatelessWidget {
  const StudentComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "My Complients",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueGrey,
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("complients")
            .where("uid", isEqualTo: uid)
            .snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                "No complaints submitted yet.",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
          final complients = snapshot.data!.docs;

          return ListView.builder(
            itemCount: complients.length,
            itemBuilder: (context, index) {
              final complient = complients[index];
              final issue = complient["category"];
              final status = complient["status"];

              return Padding(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                child: Card(
                  elevation: 5,
                  color: Colors.white,
                  child: ListTile(
                    title: Text(
                      issue,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "Status : ${status}",
                      style: TextStyle(color: Colors.green[600]),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_)=>ProcessTracking(complaintId: complient.id)));
                      },
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.green[600],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/* Scaffold(
      appBar: AppBar(title: Text("My Complaints")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("complients")
            .where("id", isEqualTo: uid)
            .snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("No complaints submitted yet."));
          }

          final complaints = snapshot.data!.docs;

          return ListView.builder(
            itemCount: complaints.length,
            itemBuilder: (context, index) {
              final complaint = complaints[index];
              final status = complaint["status"];
              final issue = complaint["issue"];

              return Card(
                margin: EdgeInsets.all(10),
                child: ListTile(
                  title: Text(issue, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Status: $status"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {

                  },
                ),
              );
            },
          );
        },
      ),
    );*/
