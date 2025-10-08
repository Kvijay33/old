import 'dart:io';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vk/view/precties/home.dart';
import 'package:vk/view/precties/lg.dart';
import 'package:vk/view/precties/likepage.dart';
import 'package:vk/view/precties/sharepage.dart';

class BottomNavbarScreen extends StatefulWidget {
  const BottomNavbarScreen({super.key});

  @override
  State<BottomNavbarScreen> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbarScreen> {
  late List<Widget> pages;
  late HomePage home;
  late Sharepage share;
  late likepage favourite;
  // late FavoritePage favoritePage;
  // late ShareScreen shareScreen;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    home = HomePage();
    share=Sharepage();
    favourite=likepage();
    // favoritePage = FavoritePage();
    // shareScreen = ShareScreen();
    pages = [home,favourite,share,];
  }

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {

    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    return Scaffold(
        key: _scaffoldKey,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/stakeimg1.jpg',
                fit: BoxFit.cover,
              ),
            ),
            Column(
              children: [
                Expanded(
                  child: pages[currentIndex],
                ),
                CurvedNavigationBar(
                  backgroundColor: Colors.transparent,
                  color: Color(0xff243642),
                  index: currentIndex,
                  onTap: (int i) {
                    if (i == 3) {
                      _scaffoldKey.currentState?.openEndDrawer();
                    } else {
                      setState(() {
                        currentIndex = i;
                      });
                    }
                  },
                  items: [
                    Icon(CupertinoIcons.home, size: 30, color: Colors.white),
                    Icon(CupertinoIcons.heart, size: 30, color: Colors.white),
                    Icon(CupertinoIcons.share, size: 30, color: Colors.white),
                    Icon(Icons.menu, size: 30, color: Colors.white),
                  ],
                ),
              ],
            ),
          ],
        ),
        endDrawer: Container(
            color: Colors.transparent,
            height: 1000,
            width: 280,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  left: 0,
                  bottom: 0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(350)),
                    child: Image.asset('assets/images/stakeimg1.jpg' ,

                        fit: BoxFit.fill),
                  ),
                ),

                Positioned(
                    top: 92,
                    left: 90,
                    right: 0,
                    child: RichText(
                        text: TextSpan(
                          text: 'krish Sompura',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1F3441)),
                        )
                    )
                ),

                Positioned(
                    top: 120,
                    left: 90,
                    right: 0,
                    child: RichText(
                        text: TextSpan(
                          text: 'krishsompura0550@gmail.com',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: Color(0xFF1F3441)),
                        )
                    )
                ),

                Positioned(
                    top: 15,
                    right: 0,
                    left: 15,
                    bottom: 690,
                    child: RichText(
                      text: TextSpan(
                        text: 'Account ',
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.w600, color: Colors.black),

                      ),
                    )
                ),

                Divider(color: Colors.black,thickness: 3,height: 120,endIndent: 150,indent: 10,),
                Positioned(
                  top: 80,
                  left: 10,
                  child: Container(


                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    width: 60,
                    height: 60,
                  ),
                ),
                Divider(color: Colors.black,thickness: 0.9,height: 320,endIndent: 10,indent: 10,),

                Positioned(
                  top: 180,
                  left: 10,
                  right: 0,
                  child: Column(
                    children: [

                      _buildDrawerOption(icon: Icons.person, title: 'Personal Details', onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      },
                      ),

                      _buildDrawerOption(icon: Icons.people, title: 'About us', onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => likepage()),
                        );
                      },
                      ),
                      _buildDrawerOption(icon: Icons.privacy_tip_rounded,title:  'Privacy & Policy', onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Sharepage()),
                        );
                      },
                      ),
                      _buildDrawerOption(icon: Icons.help,title:  'help & support', onTap:(){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      },
                      ),
                      _buildDrawerOption(icon: Icons.light_mode,title:  'Light Mode', onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      },
                      ),
                      _buildDrawerOption(icon: Icons.logout,title:  'Logout', onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => VGK()),
                        );
                      },
                      ),
                    ],
                  ),

                ),
              ],
            )
        )
    );
  }

  Widget _buildDrawerOption({required IconData icon, required String title, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child:Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                  color: Color(0xff243642),
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: Color(0xffEADFCB), size: 28),
            ),
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff243642))),
            SizedBox(width: 50),
            Icon(Icons.arrow_forward_ios,color: Color(0xff243642),),
          ],
        ),
      ),
    );
  }
  void logout(BuildContext context) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xffEADFCB),
          title: const Text("Logout", style: TextStyle(color: Color(0xff243642))),
          content: const Text("Do you want to logout?", style: TextStyle(color: Color(0xff243642))),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Color(0xff243642))),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const VGK()));
              },
              child: const Text("Yes", style: TextStyle(color: Color(0xff243642))),
            ),
          ],
        );
      },
    );
  }
}