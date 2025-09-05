
import 'package:flutter/material.dart';
import 'package:project1/Admin/AdminRegistration.dart';


import 'package:project1/auth/firebaseauth/firebaseauth.dart';
import 'package:project1/auth/screens/Register.dart';


import '../../Admin/nav/navigation.dart';
import 'bottomnav.dart';
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  bool vis = true;
  final emaicontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  String selectedRole = "student"; //
  
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                Material(
                  elevation: 5,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(60),bottomRight: Radius.circular(60)),
                  child: Container(
                    height: 400,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.only(bottomRight: Radius.circular(60),bottomLeft: Radius.circular(60))
                    ),
                    child: Padding( padding: EdgeInsets.all(26),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 40,),
                          Text("Welcome",style: TextStyle(fontSize: 42,fontWeight: FontWeight.bold,color: Colors.white),),
                          SizedBox(height: 20,),
                          Text("LogIn",style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold,color: Colors.white),),

                           SizedBox(height: 50,),
                          ToggleButtons(
                            borderRadius: BorderRadius.circular(15),
                            fillColor: Colors.blue,
                            selectedColor: Colors.white,
                            color: Colors.black,
                            isSelected:
                            [selectedRole=="student",
                              selectedRole=="admin"],
                            onPressed: (index){
                              setState(() {
                                selectedRole = (index==0)?"student":"admin";
                              });
                            },

                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text("Student"),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text("Admin"),
                              ),
                            ],

                          ),

                        ],
                      ),

                    ),
                  ),
                ),
                SizedBox(height: 20,),
                SizedBox(
                  width: 320,
                  height: 100,
                  child: TextFormField(
                    controller: emaicontroller,
                    validator: (value) => value==null || value.isEmpty ? "Enter Email" : null ,
                    decoration: InputDecoration(
                      focusColor: Colors.blueGrey,
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.blueGrey,width: 2)
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintText: "Email"
                    ),
                  ),
                ),
                SizedBox(
                  width: 320,
                  height: 100,
                  child: TextFormField(
                    obscureText:  vis,
                    controller: passwordcontroller,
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
                      suffixIcon: IconButton(onPressed: (){
                       setState(() {
                         vis = !vis;
                       });
                      }, icon: (vis)? Icon(Icons.visibility_off): Icon(Icons.visibility) )
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                ElevatedButton(
                  onPressed: () async {
                    if (_formkey.currentState!.validate()) {
                      String role = await Authentication().signInAndDetectRole(
                        email: emaicontroller.text.trim(),
                        password: passwordcontroller.text.trim(),
                      );

                      if (role == "student" && selectedRole == "student") {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => Home()), // your home/admin screen
                              (route) => false, // removes all previous routes (login screen)
                        );
                      } else if (role == "admin" && selectedRole == "admin") {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => Nav()), // your home/admin screen
                              (route) => false, // removes all previous routes (login screen)
                        );
                      } else if (role == "role-not-found") {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Role not assigned for this account")),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Invalid login: Wrong role selected")),
                        );
                      }
                    }
                  },

                  child: Text(
                    "LogIn",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    fixedSize: Size(180, 60),
                  ),
                ),



                SizedBox(height: 30,),
               Padding( padding: EdgeInsets.all(12),
                 child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Text("Don't have an Account?",style: TextStyle(fontSize: 18),),
                     GestureDetector(
                         onTap: (){
                           if(selectedRole=="student")
                             {
                               Navigator.of(context).push(MaterialPageRoute(builder: (_)=>Register()));
                             }
                           else
                             {
                               Navigator.of(context).push(MaterialPageRoute(builder: (_)=>AdminRegister()));

                             }
                         },
                         child: Text(" Register",style: TextStyle(fontSize: 19,color: Colors.black,fontWeight: FontWeight.bold),))
                   ],
                 ),
               )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
