import 'package:flutter/material.dart';
import 'package:zomato_ui/screen/data_handling.dart';

class MyDesign extends StatelessWidget{
  const MyDesign({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController username = TextEditingController();
    final TextEditingController password = TextEditingController();
     return Scaffold(
        body: Column(
          children: [
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                   bottomRight: Radius.circular(120)
                )
              ),
            child: Row(
              children: [
                SizedBox(width: 50,),
                Text("Create Accounts ",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
                Image.asset("assets/images/boy.png",height: 200,)
              ],
            ),
            ),SizedBox(height: 30,),
           Text("WELCOME BACK",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            SizedBox(height: 30,),
            Row(
              children: [
                SizedBox(width: 40,),
                Text("USERNAME ",style: TextStyle(fontWeight: FontWeight.bold),)
              ],
            ),
            SizedBox(height: 10,),
            SizedBox(
              width: 350,
              height: 60,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Username & Email",
                  prefixIcon: Icon(Icons.person,color: Colors.black,),
                   fillColor: Colors.grey[150],
                  filled: true,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.lightBlue,width: 2),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),bottomRight: Radius.circular(15)
                    )
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(15),bottomRight: Radius.circular(15))
                  )
                ),
              controller: username,  ),
            ),SizedBox(height: 30,),
            Row(
              children: [
                SizedBox(width: 40,),
                Text("PASSWORD ",style: TextStyle(fontWeight: FontWeight.bold),)
              ],
            ),SizedBox(height: 10,),
            SizedBox(
              width: 350,
              height: 60,
              child: TextField(
                decoration: InputDecoration(
                    hintText: "****************",
                    prefixIcon: Icon(Icons.lock,color: Colors.black,),
                    suffixIcon: Icon(Icons.visibility_off_rounded,color: Colors.black,),
                    fillColor: Colors.grey[150],
                    filled: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(15),bottomRight: Radius.circular(15))
                    )
                ),
             controller: password,  ),
            ),
            SizedBox(height: 15,),
            Row(
              spacing: 15,
              children: [
                SizedBox(width: 30,),
                Text("Dont have an accounts ?",style: TextStyle(fontWeight: FontWeight.bold),),
                Text("SIGN UP",style: TextStyle(color: Colors.lightBlue,fontWeight: FontWeight.bold),),
              ],
            ),SizedBox(height: 20,),
           Row(
             children: [
               Padding(padding: EdgeInsets.only(left: 260)),
                Text("Forgot Password ?",style: TextStyle(color: Colors.lightBlue,fontWeight: FontWeight.bold),)
             ],
           ),SizedBox(height: 30,),
            Container(
              width: 250,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  Colors.deepOrange,
                  Colors.black
                ]),
                borderRadius: BorderRadius.only(
                  topRight:Radius.circular(20),
                  bottomLeft: Radius.circular(20)
                )
              ),
           child:InkWell(
             onTap: (){
               Navigator.push(context, MaterialPageRoute(builder: (context)=>MyHanding(username.text.toString(),password.text.toString())));
             },
             child:Center(
               child: Text("LOG IN ",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
             ),
           )
           ),
            SizedBox(height: 20,),
            Text("Continue With ",style: TextStyle(fontWeight: FontWeight.bold),),
           SizedBox(height: 20,),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             spacing: 30,
             children: [
               Image.asset("assets/images/facebook.png",height: 30,width: 30,),
               Image.asset("assets/images/insta.png",height: 30,width: 30,),
               Image.asset("assets/images/whatsap.png",height: 30,width: 30,)
             ],
           )
          ],
        ),
     );
  }

}