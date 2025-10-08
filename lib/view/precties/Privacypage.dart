import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Privacypage extends StatefulWidget {
  const Privacypage({super.key});

  @override
  State<Privacypage> createState() => _PrivacypageState();
}

class _PrivacypageState extends State<Privacypage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   body:SingleChildScrollView(
         scrollDirection: Axis.vertical,
         child: SizedBox(
           height: 2700,
           child: Stack(
             children: [
               Positioned(
                 top: 0,
                 right: 0,
                 left: 0,
                 bottom: 0,

                 child: ClipRRect(
                   child: Image.asset(
                     'assets/images/book1.jpg',
                     fit: BoxFit.cover,
                   ),
                 ),
               ),
               Positioned(
                   top: 20,
                   left: 0,
                   child: TextButton(onPressed: (){
                     Navigator.pop(context);
                     
                     }, 
                     child: Icon(CupertinoIcons.back,size: 40,color: Colors.black,),

                   )
               ),
             ],
           ),
         ),
       ),
     
    );
  }
}
