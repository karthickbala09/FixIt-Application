import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:project1/auth/Firestore_services/Database.dart';

class Authtication {

  final FirebaseAuth auth = FirebaseAuth.instance;
  final Database firestore = Database();


// SignIn method... h


  Future <String> SignIn({required String email , required String password}) async
  {
    try{
      final UserCredential = await auth.signInWithEmailAndPassword(email: email, password: password);

      if(UserCredential.user != null)
        {
          return "YES";
        }
      else
        {
          return "Login failed";
        }
    } on FirebaseAuthException catch(e){
      if (e.code == 'user-not-found') {
        return "This email is not registered.";
      } else if (e.code == 'wrong-password') {
        return "Password is incorrect.";
      } else if (e.code == 'invalid-email') {
        return "Email format is not valid.";
      } else {
        return "Login failed: ";
      }
    }catch (e) {
      return "Unexpected error: $e";
    }
  }


  // Register//


  Future<String> RegUser({required String email, required String password,required String name}) async {
    try {
      final UserCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (UserCredential.user != null) {

        await firestore.Adduserinfo(name: name, email: email, id: UserCredential.user!.uid);
        return "YES";
      } else {
        return "Registration failed";
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        return "This email is already registered.";
      } else if (e.code == 'invalid-email') {
        return "Email format is not valid.";
      } else if (e.code == 'weak-password') {
        return "Password is too weak.";
      } else {
        return "Registration failed: ";
      }
    } catch (e) {
      return "Unexpected error: $e";
    }
  }

}

