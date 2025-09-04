import 'package:flutter/material.dart';

class Gridscreen {

  static Widget buildcard({
    required String imgpath,
    required String text,
    required VoidCallback onTap ,
}){
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Card(
          elevation: 4,
          color: Colors.white,
        
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(imgpath,height: 80,width: 80,),
              SizedBox(height: 10,),
              Text(text),
            ],
          ),
        ),
      ),
    );
}

}