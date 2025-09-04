import 'package:flutter/material.dart';

import 'mainscreen.dart';
class Commontrack extends StatefulWidget {
  const Commontrack({super.key});

  @override
  State<Commontrack> createState() => _CommontrackState();
}

class _CommontrackState extends State<Commontrack> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("View Complients",style:TextStyle(color: Colors.white,),),
      backgroundColor: Colors.blueGrey,
        automaticallyImplyLeading: false,
        leading: IconButton(onPressed: (){},
            icon: Icon(Icons.arrow_back_ios_rounded,color: Colors.white,)),
      ),
    );
  }
}
