import 'package:cloud_firestore/cloud_firestore.dart';

class AdminDatabase {
  // Admin register data
  Future<void> AddAdminuserinfo({
    required String name,
    required String email,
    required String id,
  }) async {
    await FirebaseFirestore.instance.collection("admin").doc(id).set({
      "Name": name,
      "email": email,
      "id": id,
      "role": "admin",
    });
  }
}
