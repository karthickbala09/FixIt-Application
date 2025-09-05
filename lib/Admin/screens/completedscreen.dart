import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../auth/appscreens/timeline/timelines.dart';
import 'Viewcomplients.dart';
class Completedcomplients extends StatefulWidget {
  const Completedcomplients({super.key});

  @override
  State<Completedcomplients> createState() => _CompletedcomplientsState();
}

class _CompletedcomplientsState extends State<Completedcomplients> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        title: Text("Completed",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("complients").where("status",isEqualTo:"Completed").snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("No Complients are Arrived",style: TextStyle(color: Colors.blueAccent,fontSize: 25,fontWeight: FontWeight.bold),));
          }
          final complients = snapshot.data!.docs;

          return ListView.builder(
            itemCount: complients.length,

            itemBuilder: (context, index) {

              final complient = complients[index];
              final name = complient['name'];
              final category = complient['category'];

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  height: 120,
                  child: Card(
                    color: Colors.green,
                    shadowColor: Colors.green,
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
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ComplaintDetailScreen(
                                complaintId: complient.id, // pass document id
                              ),

                            ),

                          );

                        },
                        icon: Icon(Icons.remove_red_eye_rounded, size: 30),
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
