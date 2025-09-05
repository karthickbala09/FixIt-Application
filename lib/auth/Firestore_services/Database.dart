import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Database {
  // User register data
  Future<void> Adduserinfo({
    required String name,
    required String stdid,
    required String email,
    required String id, // Firebase Auth UID
  }) async {
    await FirebaseFirestore.instance.collection("students").doc(id).set({
      "Name": name,
      "StdId": stdid,
      "email": email,
      "id": id,
      "role": "student",
    });
  }

  // Complaints data
  Future<String> Addcomplientdata({
    required String category,
    required String name,
    required String status,
    required String department,
    required String sec,
    required String year,
    required String issue,
  }) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    var docRef =
    FirebaseFirestore.instance.collection("complients").doc(); // auto ID
    await docRef.set({
      "uid":uid,
      "category": category,
      "name": name,
      "department": department,
      "section": sec,
      "year": year,
      "issue": issue,
      "status": "New",  // 👈 explicitly set default
      "time": DateTime.now().toString(),
    });
    return docRef.id; // return  document ID
  }
}

// Get name from student data
Future<String> getname(String uid) async {
  DocumentSnapshot doc =
  await FirebaseFirestore.instance.collection("students").doc(uid).get();
  if (doc.exists && doc.data() != null) {
    return doc['Name'];
  } else {
    return "Unknown";
  }
}
