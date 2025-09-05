import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AdminMainscreen extends StatefulWidget {
  const AdminMainscreen({super.key});

  @override
  State<AdminMainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<AdminMainscreen> {
  final uid = FirebaseAuth.instance.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "FiXiT",
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28),
        ),
        backgroundColor: Colors.blueGrey,
        automaticallyImplyLeading: false,
        leading: const Icon(
          Icons.handyman_rounded,
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Welcome Container
            Padding(
              padding: const EdgeInsets.all(15),
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(30),
                shadowColor: Colors.black54,
                child: Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.blue[400],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Stack(
                    children: [
                      const Positioned(
                        top: 50,
                        left: 90,
                        child: Text(
                          "Welcome",
                          style: TextStyle(
                              fontSize: 35,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const Positioned(
                        top: 60,
                        left: 10,
                        child: Icon(
                          Icons.handyman_rounded,
                          color: Colors.blueGrey,
                          size: 70,
                        ),
                      ),
                      Positioned(
                        top: 100,
                        left: 90,
                        child: StreamBuilder<DocumentSnapshot>(
                          stream: FirebaseFirestore.instance
                              .collection("admin")
                              .doc(uid)
                              .snapshots(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const CircularProgressIndicator(
                                  color: Colors.white);
                            }
                            if (!snapshot.hasData || !snapshot.data!.exists) {
                              return const Text(
                                "Unknown",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 25,
                                    fontWeight: FontWeight.w500),
                              );
                            }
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
                      const Positioned(
                        top: 180,
                        left: 70,
                        child: Text(
                          "Your action, their solution.",
                          style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Stats Boxes
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  StreamStatusBox(
                    title: "New Requests",
                    color: Colors.blue.shade400,
                    borderColor: Colors.blue.shade700,
                    statusFilter: "New",
                  ),
                  const SizedBox(height: 15),
                  StreamStatusBox(
                    title: "Pending Requests",
                    color: Colors.red.shade400,
                    borderColor: Colors.red.shade700,
                    statusFilter: "Pending",
                  ),
                  const SizedBox(height: 15),
                  StreamStatusBox(
                    title: "Completed Requests",
                    color: Colors.green.shade400,
                    borderColor: Colors.green.shade700,
                    statusFilter: "Completed",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ✅ Custom widget for real-time status count
class StreamStatusBox extends StatelessWidget {
  final String title;
  final Color color;
  final Color borderColor;
  final String statusFilter;

  const StreamStatusBox({
    super.key,
    required this.title,
    required this.color,
    required this.borderColor,
    required this.statusFilter,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("complients")
          .where("status", isEqualTo: statusFilter)
          .snapshots(),
      builder: (context, snapshot) {
        int count = 0;
        if (snapshot.hasData) {
          count = snapshot.data!.docs.length;
        }

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          width: double.infinity,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: borderColor, width: 2),
            boxShadow: [
              BoxShadow(
                color: borderColor.withOpacity(0.5),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              Text(count.toString(),
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        );
      },
    );
  }
}
