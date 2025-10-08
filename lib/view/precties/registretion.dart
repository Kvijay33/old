import 'package:flutter/material.dart';

class Rg extends StatefulWidget {
  const Rg({super.key});

  @override
  State<Rg> createState() => _RgState();
}

class _RgState extends State<Rg> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,

      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          children: [
            Positioned(
              top: 40,
              left: 20,
              child: RichText(
                text: TextSpan(
                  text: 'R',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 70,
                    fontFamily: 'Roboto condensed',
                  ),
                  children: [
                    TextSpan(
                      text: 'egistretion\n',
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Roboto condensed',
                      ),
                    ),
                    TextSpan(
                      text: "W",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontStyle: FontStyle.normal,
                        fontFamily: 'Roboto condensed',
                      ),
                    ),

                    TextSpan(
                      text: "ELCOME TO YOUR OWN\n BOOK SHELF! ",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontStyle: FontStyle.normal,
                        fontFamily: 'Roboto condensed',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,

              child: Container(
                height: 600,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/book1.jpg'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(70),
                    topRight: Radius.circular(70),
                  ),
                ),

                child: Card(
                  elevation: 10,
                  shadowColor: Colors.blueGrey,
                  margin: EdgeInsets.only(
                    top: 80,
                    right: 30,
                    left: 30,
                    bottom: 320,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(12),
                        child: Image.asset(
                          'assets/images/book1.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(bottom: 50, left: 0, right: 0),
                        height: 10,
                        width: double.infinity,
                        decoration: BoxDecoration(

                        ),

                        child: Divider(
                          indent: 10,
                          endIndent: 10,
                          color: Colors.blueGrey.shade700,
                          thickness: 3,
                          radius: BorderRadius.circular(50),
                        ),
                      ),
                      Container(
                        height: 30,
                        width: double.infinity,
                        margin: EdgeInsets.only(top: 20, left: 0, right: 0),
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'Name',
                            hintText: 'Name',
                            suffixIcon: Icon(Icons.person_outline),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            floatingLabelAlignment:
                                FloatingLabelAlignment.start,
                            fillColor: Colors.transparent,
                            filled: true,
                          ),
                        ),
                      ),

                      Container(
                        height: 30,
                        width: double.infinity,
                        margin: EdgeInsets.only(top: 80, left: 0, right: 0),

                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'Email',
                            hintText: 'Email Address',
                            suffixIcon: Icon(Icons.email_outlined),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            floatingLabelAlignment:
                                FloatingLabelAlignment.start,
                            fillColor: Colors.transparent,
                            filled: true,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          top: 80,
                        ),
                        height: 10,
                        width: double.infinity,

                        child: Divider(
                          indent: 10,
                          endIndent: 10,
                          color: Colors.blueGrey.shade700,
                          thickness: 3,
                          radius: BorderRadius.circular(50),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        margin: EdgeInsets.only(top: 150, left: 0, right: 0),

                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'Password',
                            hintText: 'Pass',
                            suffixIcon: Icon(Icons.password),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            floatingLabelAlignment:
                                FloatingLabelAlignment.start,
                            fillColor: Colors.transparent,
                            filled: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 210,
              left: 50,
              right: 50,
              child: Container(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey.shade600,
                    alignment: Alignment.center,
                    shadowColor: Colors.blue,
                    elevation: 5,
                    tapTargetSize: MaterialTapTargetSize.padded,
                  ),
                  onPressed: () {},
                  child: Text(
                    'Register',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 110,
              left: 170,
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Text(
                        "G",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: -60,
              left: 70,
              child: Container(
                margin: EdgeInsets.only(top: 0,right: 0,left: 0,bottom: 0),
                child: SizedBox(
                  width: 250,
                  height: 250,
              
                  child: Image.asset("assets/images/book-removebg-preview.png"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
