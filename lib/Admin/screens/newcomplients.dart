import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:project1/Admin/screens/Viewcomplients.dart';
import 'package:project1/auth/appscreens/complient.dart';

class Newcomplients extends StatefulWidget {
  const Newcomplients({super.key});

  @override
  State<Newcomplients> createState() => _NewcomplientsState();
}

class _NewcomplientsState extends State<Newcomplients> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Complients",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueGrey,
      ),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("complients").where("status",isEqualTo:"New").snapshots(),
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
                    color: Colors.lightBlueAccent,
                    shadowColor: Colors.blue,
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
