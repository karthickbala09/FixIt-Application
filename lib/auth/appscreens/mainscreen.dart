import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project1/auth/Firestore_services/Database.dart';
import 'package:project1/auth/appscreens/complient.dart';
import 'package:project1/auth/appscreens/gridscreen.dart';

import '../Firestore_services/Database.dart' as _service;
class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  @override

final List<Map<String ,dynamic>> griditems = [
    {"Image" : "assest/carpenter.png","text" :"Furniture"},
    {"Image" : "assest/electrical-service.png","text" :"Electrical"},
    {"Image" : "assest/plumbing.png","text" :"Plumbing"},
    {"Image" : "assest/wifi.png","text" :"Network"},
  ];
  final uid   = FirebaseAuth.instance.currentUser!.uid;

  @override


  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("FiXiT",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 28),),
        backgroundColor: Colors.blueGrey,
        automaticallyImplyLeading: false,
        leading:  Icon(Icons.handyman_rounded,color: Colors.white,),

      ),
      body: ListView(
        children: [
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.all(10),
            child: Stack(children: [
              Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  height: 250,
                  width: 400,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.blue[300],
                  ),
                  child: Padding(
                      padding: EdgeInsets.only(left: 90,top: 50),
                      child: Text("Welcome",style: TextStyle(fontSize: 35,color: Colors.white,fontWeight: FontWeight.bold),)),
                ),
              ),
              Positioned(
                  top: 60,
                  left: 10,
                  child: Icon(Icons.handyman_rounded,color: Colors.blueGrey,size: 70,)),

              Positioned(
                top: 100,
                left: 90,
                child: StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("students")
                      .doc(uid) // 👈 only this student
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return CircularProgressIndicator(color: Colors.white);
                    }
                    if (!snapshot.hasData || !snapshot.data!.exists) {
                      return Text(
                        "Unknown",
                        style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w500),
                      );
                    }

                    // 👇 fetch the name field
                    final name = snapshot.data!['Name'];

                    return Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  },
                ),
              ),

              Positioned(
                  top: 180,
                  left: 70,
                  child: Text("Report now, repair soon.",style: TextStyle(color: Colors.blueGrey,fontSize: 18,fontWeight: FontWeight.bold),))
            ],),
          ),
        SizedBox(height: 40,),

        GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 2,mainAxisSpacing: 2),
            itemCount:  griditems.length,

            
            itemBuilder: (context,index)
        {
          return Gridscreen.buildcard(
              imgpath: griditems[index]['Image'], text: griditems[index]['text'],
              onTap: ()
              { Navigator.of(context).push(MaterialPageRoute(builder: (context)=>complient(category: griditems[index]['text']))); }

          );

        })


        ],
      ),
    );
  }
}

extension on QuerySnapshot<Map<String, dynamic>> {
  operator [](String other) {}
}
