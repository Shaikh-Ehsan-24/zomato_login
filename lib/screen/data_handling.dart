import 'package:flutter/material.dart';
import 'package:zomato_ui/screen/app_design.dart';
class MyHanding extends StatelessWidget{

  String? username ;
  String? password;
  MyHanding(this.username,this.password, {super.key});


  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: Column(
      children: [
        Row(
          children: [
           Padding(padding: EdgeInsets.only(left: 30,top: 50),
           child:   IconButton(onPressed: (){
             Navigator.pop(context,MyDesign());
           }, icon: Icon(Icons.arrow_back),iconSize: 40,),)
          ],
        ),SizedBox(height: 300,),
       Center(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
              Text("Log In Successfully !",style: TextStyle(fontWeight: FontWeight.bold),),
             SizedBox(height: 20,),
             Text("Username : $username",style: TextStyle(fontWeight: FontWeight.bold),),
             SizedBox(height: 20,),
             Text("Password : $password",style: TextStyle(fontWeight: FontWeight.bold),)
           ],
         ),
       )
      ],
    ),
   );
  }

}