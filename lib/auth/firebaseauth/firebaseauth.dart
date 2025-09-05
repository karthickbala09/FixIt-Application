import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:project1/auth/Firestore_services/Database.dart';
class Authentication {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final Database firestore = Database();

  Future<String> signInAndDetectRole({
    required String email,
    required String password,
  }) async { try {
    final userCredential = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final uid = userCredential.user!.uid;

    // Check student
    final studentDoc =
    await FirebaseFirestore.instance.collection('students').doc(uid).get();
    if (studentDoc.exists) return "student";

    // Check admin
    final adminDoc =
    await FirebaseFirestore.instance.collection('admin').doc(uid).get();
    if (adminDoc.exists) return "admin";

    return "role-not-found";
  } on FirebaseAuthException catch (e) {
    return e.code; // return exact error
  }
  }

  Future<String> registerUser({
    required String email,
    required String password,
    required String name,
    required String stdid,
  }) async {
    try {
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userCredential.user != null) {
        await firestore.Adduserinfo(
          name: name,
          email: email,
          stdid: stdid,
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
