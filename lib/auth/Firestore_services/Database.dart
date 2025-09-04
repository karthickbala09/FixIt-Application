import 'package:cloud_firestore/cloud_firestore.dart';

class Database {

  Future Adduserinfo({required String name,required String email,required String id}) async
  {
    return await FirebaseFirestore.instance.collection("students").doc().set({
      "Name" : name,
      "email" : email,
      "id" : id,
    });
  }
  Future Addcomplientdata({required String category,required String name , required String department,required String sec , required String year , required String issue}) async{
     return await FirebaseFirestore.instance.collection("complients").doc().set({
       "category" : category,
       "name" : name,
       "department":department,
       "section" : sec,
       "year":year,
       "issue":issue,
     });
  }
}