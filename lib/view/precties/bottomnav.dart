import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vk/view/precties/Privacypage.dart';
import 'package:vk/view/precties/DetailPage.dart';
import 'package:vk/view/precties/helppage.dart';
import 'package:vk/view/precties/home.dart';
import 'package:vk/view/precties/lg.dart';
import 'package:vk/view/precties/likepage.dart';
import 'package:vk/view/precties/personaldata.dart';
import 'package:vk/view/precties/sharepage.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  late List<Widget> _pages;
  late HomePage home;
  late Sharepage share;
  late likepage favourite;

  @override
  void initState() {
    super.initState();
    home = HomePage();
    share = Sharepage();
    favourite = likepage();
    // favoritePage = FavoritePage();
    // shareScreen = ShareScreen();
    _pages = [home, favourite, share];
  }

  int currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    bool isLandscape;
    MediaQuery.of(context).orientation == Orientation.landscape;
    return Scaffold(
      key: _scaffoldKey,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image(
              image: AssetImage('assets/images/book1.jpg'),
              fit: BoxFit.fill,
            ),
          ),
          Column(
            children: [
              Expanded(child: _pages[currentIndex]),
              CurvedNavigationBar(height: 55,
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
                  Icon(CupertinoIcons.house, size: 25, color: Colors.white),
                  Icon(CupertinoIcons.heart, size: 25, color: Colors.white),
                  Icon(CupertinoIcons.share, size: 25, color: Colors.white),
                  Icon(Icons.menu, size: 25, color: Colors.white),
                ],
              ),
            ],
          ),
        ],
      ),
      endDrawer: Container(
        color: Colors.transparent,
        height: 1000,
        width: 300,
        child: Stack(
          children: [
            Positioned(
              top: 0,
              right: 0,
              left: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(300),
                ),
                child: Image.asset('assets/images/book1.jpg', fit: BoxFit.fill),
              ),
            ),
            Positioned(
              top: 20,
              right: 100,

              child: Text(
                'Account',
                style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
              ),
            ),
            Positioned(
              top: 95,
              right: 30,

              child: Text(
                'Vijay Kanzariya',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            Positioned(
              top: 140,
              right: 58,
              child: RichText(
                text: TextSpan(
                  text: 'kanzariyavijay456@gmail.com',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F3441),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              left: 0,
              bottom: 510,
              child: Divider(
                height: 10,
                color: Colors.black,
                thickness: 4,
                endIndent: 10,
                indent: 10,
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              left: 50,
              bottom: 698,
              child: Divider(
                height: 10,
                color: Colors.black,
                thickness: 4,
                endIndent: 90,
                indent: 10,
              ),
            ),
            Positioned(
              top: 180,
              left: 10,
              right: 0,
              child: Column(
                children: [
                  _buildDrawerOption(
                    icon: Icons.person,
                    title: 'Personal Details',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Personaldata()),
                      );
                    },
                  ),
                  _buildDrawerOption(
                    icon: Icons.people_alt_outlined,
                    title: 'About_Us',
                    onTap: () {
                    },
                  ),
                  _buildDrawerOption(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy & Policy',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Privacypage()),
                      );
                    },
                  ),
                  _buildDrawerOption(
                    icon: Icons.help,
                    title: 'Help & Support',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Helppage()),
                      );
                    },
                  ),
                  _buildDrawerOption(
                    icon: Icons.light_mode_outlined,
                    title: 'Light Mode',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Privacypage()),
                      );
                    },
                  ),
                  _buildDrawerOption(
                    icon: Icons.logout,
                    title: 'Logout',
                    onTap: () {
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
        ),
      ),
    );
  }

  _buildDrawerOption({
    required IconData icon,
    required String title,
    required Null Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                  color: Colors.blueGrey.shade900,
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: Colors.blueGrey.shade500, size: 28),
            ),
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey.shade600)),
            SizedBox(height: 50,),
            Icon(Icons.arrow_forward_ios,color: Color(0xff243642),),
          ],
      )
      ),
    );
  }
}


