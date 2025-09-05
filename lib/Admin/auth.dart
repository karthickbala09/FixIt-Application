

import 'package:firebase_auth/firebase_auth.dart';

import 'package:project1/Admin/Admin%20data/admindata.dart';

class AdminAuth {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final AdminDatabase firestore = AdminDatabase();

  Future<String> registerAdmin({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userCredential.user != null) {
        await firestore.AddAdminuserinfo(
          name: name,
          email: email,
          id: userCredential.user!.uid,
        );
        return "YES";
      }
      return "Registration failed";
    } catch (e) {
      return "Error: $e";
    }
  }
}
