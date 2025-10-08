import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vk/view/precties/home.dart';
import 'package:vk/view/precties/lg.dart';

class Personaldata extends StatefulWidget {
  const Personaldata({super.key});

  @override
  State<Personaldata> createState() => _PersonaldataState();
}

class _PersonaldataState extends State<Personaldata> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SizedBox(
          height: 850,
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
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    CupertinoIcons.back,
                    size: 40,
                    color: Colors.black,
                  ),
                ),
              ),

              Center(
                child: Container(
                  height: 180,
                  width: 180,
                  margin: EdgeInsets.only(top: 0, left: 0, right: 0,bottom: 200),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(100)),
                    color: Colors.white,
                    image: DecorationImage(
                      image: AssetImage('assets/images/img.png'),
                    ),
                  ),
                ),
              ),
              Center(
                child: Container(
                  height: 50,
                  width: 330,
                  margin: EdgeInsets.only(left: 0, right: 0, top: 80),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Colors.white38,
                  ),

                  child: Center(
                    child: Text(
                      "Vijay Kanzariya",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              Center(
                child: Container(
                  height: 50,
                  width: 330,
                  margin: EdgeInsets.only(left: 0, right: 0, top: 200),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Colors.white38,
                  ),

                  child: Center(
                    child: Text(
                      "Email",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),


              Center(
                child: Container(
                  height: 50,
                  width: 300,
                  margin: EdgeInsets.only(left: 0, right: 00, top: 500),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(100)),
                    color: Colors.transparent,

                  ),

                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>VGK()),(Route<dynamic>route) => false,);
                    },
                    style: OutlinedButton.styleFrom(iconColor: Colors.blue),
                    child: Icon(
                      Icons.logout_outlined,
                      size: 40,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
