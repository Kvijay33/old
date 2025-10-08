import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Helppage extends StatefulWidget {
  const Helppage({super.key});

  @override
  State<Helppage> createState() => _HelppageState();
}

class _HelppageState extends State<Helppage> {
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
