import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Sharepage extends StatefulWidget {
  const Sharepage({super.key});

  @override
  State<Sharepage> createState() => _SharepageState();
}

class _SharepageState extends State<Sharepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SizedBox(
          height: 1000,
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
                top: 60,
                left: 30,
                child: RichText(
                  text: TextSpan(
                    text: 'S',
                    style: TextStyle(
                      color: Colors.blueGrey.shade700,
                      fontWeight: FontWeight.w600,
                      fontSize: 40,
                    ),
                    children: [
                      TextSpan(
                        text: 'HARE ',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 27,
                        ),
                      ),
                      TextSpan(
                        text: 'T',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 40,
                        ),
                      ),
                      TextSpan(
                        text: 'HIS ',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 27,
                        ),
                      ),
                      TextSpan(
                        text: 'A',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 40,
                        ),
                      ),
                      TextSpan(
                        text: 'PP\n',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 27,
                        ),
                      ),
                      TextSpan(
                        text: 'W',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 40,
                        ),
                      ),
                      TextSpan(
                        text: 'ITH ',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 27,
                        ),
                      ),
                      TextSpan(
                        text: 'Y',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 40,
                        ),
                      ),
                      TextSpan(
                        text: 'OUR ',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 27,
                        ),
                      ),
                      TextSpan(
                        text: 'F',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 40,
                        ),
                      ),
                      TextSpan(
                        text: 'RIENDS!',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 27,
                        ),
                      ),
                    ],
                  ),
                ),
              ),


              Positioned(
                top: 200,
                left: 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          margin: EdgeInsets.only(left: 5,bottom: 10),
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                            image: DecorationImage(
                              image: AssetImage('assets/images/img_1.png'),
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Container(
                                margin: EdgeInsets.only(left: 50,bottom: 10),
                                height: 30,
                                width: 160,
                                child: RichText(
                                  text: TextSpan(
                                    text: 'Whats App',
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blueGrey.shade700,
                                    ),
                                  ),
                                ),
                              ),
                            Divider(
                              color: Colors.blue,
                              thickness: 3,
                              height: 5,
                            ),
                          ],
                        ),
                      ],
                    ),

                    Row(
                      children: [

                        Container(
                            margin: EdgeInsets.only(left: 5,bottom: 10),
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(50),
                              ),
                              image: DecorationImage(
                                image: AssetImage('assets/images/img_2.png'),
                              ),
                            ),
                          ),


                        Column(
                          children: [
                            Container(
                                margin: EdgeInsets.only(left: 50),
                                height: 30,
                                width: 160,
                                child: RichText(
                                  text: TextSpan(
                                    text: 'Face Book',
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blueGrey.shade700,
                                    ),
                                  ),
                                ),
                              ),
                            Divider(
                              indent: 10,
                              endIndent: 10,
                              thickness: 30,
                              color: Colors.blue,
                              height: 10,radius: BorderRadius.all(Radius.circular(10)),
                            ),
                          ],
                        ),

                      ],
                    ),



                    Row(
                      children: [
                        Container(
                            margin: EdgeInsets.only(left: 5,bottom: 10),
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(50),
                              ),
                              image: DecorationImage(
                                image: AssetImage('assets/images/img_3.png'),
                              ),
                            ),
                          ),


                       Container(
                            margin: EdgeInsets.only(left: 50),
                            height: 30,
                            width: 160,
                            child: RichText(
                              text: TextSpan(
                                text: 'INSTAGRAM',
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blueGrey.shade700,
                                ),
                              ),
                            ),
                          ),
                        Divider(
                          indent: 10,
                          endIndent: 10,
                          thickness: 30,
                          color: Colors.blue,
                          height: 10,radius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ],
                    ),


                    Row(
                      children: [
                        Container(
                            margin: EdgeInsets.only(left: 5,bottom: 10),
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              image: DecorationImage(
                                image: AssetImage('assets/images/img_7.png'),
                              ),
                            ),
                          ),


                        Container(
                            margin: EdgeInsets.only(left: 50),
                            height: 30,
                            width: 160,
                            child: RichText(
                              text: TextSpan(
                                text: 'TWITTER',
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blueGrey.shade700,
                                ),
                              ),
                            ),
                          ),
                        Divider(
                          indent: 10,
                          endIndent: 10,
                          thickness: 30,
                          color: Colors.blue,
                          height: 10,radius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ],
                    ),


                    Row(
                      children: [
                        Container(
                            margin: EdgeInsets.only(left: 5),
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(50),
                              ),
                              image: DecorationImage(
                                image: AssetImage('assets/images/img_9.png',),fit: BoxFit.cover,
                              ),
                            ),
                          ),


                       Container(
                            margin: EdgeInsets.only(left: 50),
                            height: 30,
                            width: 160,
                            child: RichText(
                              text: TextSpan(
                                text: 'MORE',
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blueGrey.shade700,
                                ),
                              ),
                            ),
                          ),

                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
