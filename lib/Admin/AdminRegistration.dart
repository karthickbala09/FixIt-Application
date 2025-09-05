import 'package:flutter/material.dart';
import 'package:project1/Admin/auth.dart';
import 'package:project1/auth/firebaseauth/firebaseauth.dart';
import 'package:project1/auth/screens/login.dart';
class AdminRegister extends StatefulWidget {
  const AdminRegister({super.key});

  @override
  State<AdminRegister> createState() => _RegisterState();
}

class _RegisterState extends State<AdminRegister> {
  @override
  final name = TextEditingController();
  final email = TextEditingController();
  final pass= TextEditingController();
  final confirmpass = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Form(
          key: _formkey,
          child: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.all(20),
              child: Column(

                children: [
                  Align(child: IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, icon: Icon(Icons.arrow_back_ios_rounded)),
                    alignment: Alignment.topLeft,),
                  SizedBox(height:60 ,),
                  SizedBox(
                    width: 320,
                    height: 100,
                    child: TextFormField(
                      controller: name,
                      validator: (value)=> value==null || value.isEmpty ? "Enter Name" : null,
                      decoration: InputDecoration(
                        focusColor: Colors.blueGrey,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blueGrey,width: 2)
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: "Name",

                      ),
                    ),
                  ),

                  SizedBox(height: 10,),

                  SizedBox(
                    width: 320,
                    height:100,
                    child: TextFormField(
                      controller: email,
                      validator: (value){
                        if(value == null || value.isEmpty)
                          {
                            return "Enter  Email";
                          }
                        if (!value.trim().toLowerCase().contains("admin@gmail.com")) {
                          return "Only admin emails are allowed";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        focusColor: Colors.blueGrey,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blueGrey,width: 2)
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: "Email",

                      ),
                    ),
                  ),
                  SizedBox(height: 10,),

                  SizedBox(
                    width: 320,
                    height: 100,
                    child: TextFormField(
                      controller: pass,
                      validator: (value)=> value==null || value.isEmpty ? "Enter Password" : null,
                      decoration: InputDecoration(
                        focusColor: Colors.blueGrey,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blueGrey,width: 2)
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: "Password",

                      ),
                    ),
                  ),
                  SizedBox(height: 10,),

                  SizedBox(
                    width: 320,
                    height: 100,
                    child: TextFormField(
                      controller: confirmpass,
                      validator: (value)=> value==null || value.isEmpty ? "Enter Password" : null,
                      decoration: InputDecoration(
                        focusColor: Colors.blueGrey,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blueGrey,width: 2)
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: "Confirm Password",

                      ),
                    ),
                  ),
                  SizedBox(height: 50,),
                  ElevatedButton(onPressed: ()async{
                    if(_formkey.currentState!.validate()) {
                      final mes = await AdminAuth().registerAdmin(email: email.text
                          .trim(),
                          password: pass.text.trim(),
                          name: name.text.trim());

                      if (mes == "YES") {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text("Registered Succesfully"),
                          backgroundColor: Colors.blueGrey,
                          behavior: SnackBarBehavior.floating,));
                        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Login()));
                      }
                      else {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text("$mes"),
                          backgroundColor: Colors.blueGrey,
                          behavior: SnackBarBehavior.floating,));
                      }
                    }

                  }, child: Text("Register",style: TextStyle(color: Colors.white,fontSize: 20),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      fixedSize: Size(180, 60),),
                  ),








                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
