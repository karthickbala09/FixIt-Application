import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'Viewcomplients.dart';

class Pendingcomplients extends StatefulWidget {
  const Pendingcomplients({super.key});

  @override
  State<Pendingcomplients> createState() => _PendingcomplientsState();
}

class _PendingcomplientsState extends State<Pendingcomplients> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        title: Text(
          "Pending",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("complients")
            .where("status", isEqualTo: "Pending")
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                "No more pendings",
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
          final complient = snapshot.data!.docs;
          return ListView.builder(
            itemCount: complient.length,
            itemBuilder: (context, index) {
              final complientss = complient[index];
              final name = complientss['name'];
              final category = complientss['category'];

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  height: 120,
                  child: Card(
                    color: Colors.redAccent,
                    shadowColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      //   side: BorderSide(color: Colors.red[400]!)
                    ),
                    elevation: 4,
                    child: ListTile(
                      title: Text(
                        "$name",
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        category,
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          ComplaintDetailScreen(
                            complaintId: complientss.id,
                          ).updateStatus("Completed");
                        },
                        icon: Icon(
                          Icons.pending_actions,
                          size: 30,
                          color: Colors.greenAccent,
                        ),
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
