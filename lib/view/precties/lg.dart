import 'package:flutter/material.dart';
import 'package:vk/view/precties/bottomnav.dart';
import 'package:vk/view/precties/home.dart';
import 'package:vk/view/precties/registretion.dart';

class VGK extends StatefulWidget {
  const VGK({super.key});

  @override
  State<VGK> createState() => _RgState();
}

class _RgState extends State<VGK> {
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
              top: 50,
              left: 20,
              child: RichText(
                text: TextSpan(
                  text: 'L',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 80,
                    fontFamily: 'Roboto condensed',
                  ),
                  children: [
                    TextSpan(
                      text: 'OGIN\n',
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
                    bottom: 380,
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
                        margin: EdgeInsets.only(bottom: 0, left: 0, right: 0),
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
                        height: 30,
                        width: double.infinity,
                        margin: EdgeInsets.only(top: 20, left: 0, right: 0),
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'Email',
                            hintText: 'Email Address',
                            suffixIcon: Icon(Icons.attach_email),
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
                            labelText: 'Password',
                            hintText: 'Password',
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
              bottom: 325,
              right: 1,
              child: Column(
                children: [
                  SizedBox(
                    width: 180,
                    height: 50,

                    child: Center(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Rg()),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.transparent),
                          elevation: 5,
                          tapTargetSize: MaterialTapTargetSize.padded,
                        ),
                        child: Text(
                          "Forgot password ?",
                          style: TextStyle(
                            color: Colors.blueGrey.shade700,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 260,
              left: 50,
              right: 50,
              child: SizedBox(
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
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Bottomnav()));
                  },
                  child: Text(
                    'Login',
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
              bottom: 195,
              left: 50,
              child: Column(
                children: [
                  SizedBox(
                    width: 300,
                    height: 100,

                    child: Center(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Rg()),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.transparent),
                          elevation: 5,
                          tapTargetSize: MaterialTapTargetSize.padded,
                        ),
                        child: Text(
                          "If You Are New Reader!! SingUp?",
                          style: TextStyle(
                            color: Colors.blueGrey.shade700,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 135,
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
              left: 50,
              child: Container(
                margin: EdgeInsets.only(top: 0, right: 0, left: 0, bottom: 0),
                child: SizedBox(
                  width: 300,
                  height: 300,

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
