import 'package:flutter/material.dart';
class Eventcard extends StatelessWidget {
  final bool ispast;
  final String text;
  const Eventcard({super.key,required this.ispast,required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Container(
        height: 80,
        width: 200,
        decoration: BoxDecoration(
          color: ispast? Colors.green:Colors.green.shade100,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(child: Text(text,style: TextStyle(
          color: ispast?Colors.white:Colors.grey,fontWeight: FontWeight.bold,fontSize: 20
        ),)),
      ),
    );
  }
}
