import 'package:flutter/material.dart';
import 'package:project1/auth/Firestore_services/Database.dart';
import 'package:project1/auth/appscreens/commontrack.dart';
import 'package:project1/auth/appscreens/mainscreen.dart';
class complient extends StatefulWidget {
  final String category;
  const complient({Key? key,required this.category}) : super(key: key);

  @override
  State<complient> createState() => _complientState();
}

class _complientState extends State<complient> {
  @override
  String selectedyear ="";
  String selectedsec = "";
  String selecteddept ="";
  final List dept = ["IT","CSE","ECE","EEE"];
  final List section = ["A","B","C","D"];
  final List year = ["I","II","III","IV"];
  final name = TextEditingController();
  final description  = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        title: Text(" Report On ${widget.category}",style: TextStyle(color: Colors.white),),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_rounded,color: Colors.white,)),
      ),
      
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20,vertical: 5),
          child: Form(
            key: _formkey,
            child: Column(children: [
              SizedBox(height: 20,),

              TextFormField(
                initialValue: widget.category, // Pre-fill with the category passed from previous screen
                readOnly: true,               // Prevent user editing
                decoration: InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueGrey, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 30,),
              SizedBox(
                width: 320,
                height: 100,
                child: TextFormField(
                  controller:name ,
                  validator: (value) => value==null || value.isEmpty ? "Enter Name" : null ,
                  decoration: InputDecoration(
                      focusColor: Colors.blueGrey,
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.blueGrey,width: 2)
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintText: "Name"
                  ),
                ),
              ),

              DropdownButtonFormField(

                  decoration: InputDecoration(

                      hintText: "Department",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),

                    ),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey,width: 2)

                    )
                  ),
                  items: dept.map((e)=>DropdownMenuItem(child:Text(e),value: e,)).toList(),
                  onChanged: (value){
                setState(() {
                  selecteddept = value as String;
                });
                  },
                validator: (value) => value == null ? 'Please select a department' : null,),


              SizedBox(height: 30,),

              DropdownButtonFormField(
                decoration: InputDecoration(

                    hintText: "Section",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),

                    ),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey,width: 2)

                    )
                ),
                items: section.map((e)=>DropdownMenuItem(child:Text(e),value: e,)).toList(),
                onChanged: (value){
                  setState(() {
                    selectedsec = value as String;
                  });
                },
                validator: (value) => value == null ? 'Please select a Section' : null,),


              SizedBox(height: 30,),

              DropdownButtonFormField(
                decoration: InputDecoration(

                    hintText: "Year",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),

                    ),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey,width: 2)

                    )
                ),
                items: year.map((e)=>DropdownMenuItem(child:Text(e),value: e,)).toList(),
                onChanged: (value){
                  setState(() {
                    selectedyear = value as String;
                  });
                },
                validator: (value) => value == null ? 'Please select a year' : null,),






              SizedBox(height:30,),
              SizedBox(
                width: 320,
                height: 100,
                child: TextFormField(
                  maxLines: 5,
                  controller:description ,
                  validator: (value) => value==null || value.isEmpty ? "Please Enter " : null ,
                  decoration: InputDecoration(
                      focusColor: Colors.blueGrey,
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.blueGrey,width: 2)
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintText: "Describe the Issue..."
                  ),
                ),
              ),


              SizedBox(height: 20,),
              SizedBox(
                  height: 60,
                  width: 120,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),

                      onPressed: () async{
                        if(_formkey.currentState!.validate())
                          {
                             await Database().Addcomplientdata(
                                 category: widget.category,
                                 name: name.text.trim(),
                                 department: selecteddept .trim(),
                                 sec: selectedsec.trim(),
                                 year: selectedyear.trim(),
                                 issue: description.text.trim(),
                                 status : "submited",
                             );
                             Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Repoted Successfully",style: TextStyle(color: Colors.white,fontSize:22),),
                                behavior: SnackBarBehavior.floating,
                                  backgroundColor: Colors.green,
                                  margin: EdgeInsets.all(12),
                                  duration: Duration(seconds: 3),
                                  shape: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide(color: Colors.green)
                                  ),

                                ));

                          }
                      },

                      child: Text("Submit",style: TextStyle(color: Colors.white),))),

            ],),
          ),
        ),
      ),
    );
  }
}
