import 'dart:convert';
import 'dart:core';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vk/view/precties/DetailPage.dart';
import 'package:vk/view/precties/lg.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _homepageState();
}

class _homepageState extends State<HomePage> {
  final List<String> _assetImage = [
    'assets/images/apj.jpg',
    'assets/images/bhagavadgita.jpg',
    "assets/images/Harrypotter.jpg",
    'assets/images/img.png',
    'assets/images/mahabhart.jpg',
  ];


  final List<Map<String, String>> bookDetail = [
    {
      "id": "book",
      "image": 'assets/images/img.png',
      "title": 'The White Tiger',
      "author": 'Arvind Adiga',
      "Data":'',

    },
    {
      "id": "book1",
      "image": 'assets/images/apj.jpg',
      "title": 'The Wings Of Fire',
      "author": 'Dr APJ Abdul Kalam',
      "Data":'\nThis book is being released at a time when Indias technological endeavours, to assert its sovereignty and strengthen its security, arequestioned by many in the world.',
    },
    {
      "id": "book2",
      "image": 'assets/images/Harrypotter.jpg',
      "title": 'The HarryPorter ',
      "author": 'J.K.Rowling',
      "Data":'',
    },
    {
      "id": "book3",
      "image": 'assets/images/mahabhart.jpg',
      "title": 'The MahabHart ',
      "author": 'Ved Vyasa',
      "Data":'',
    },
    {
      "id": "book4",
      "image": 'assets/images/bhagavadgita.jpg',
      "title": 'A Brief History of India ',
      "author": 'Alain Danielou',
      "Data":'',
    },
  ];

  Set<int> heart = {};
  late String imagePath;
  late String title;

  @override
  // void initState() {
  //   super.initState();
  //   _loadFavorites();
  //
  // }
  //
  // //Load
  // Future<void> _loadFavorites() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   List<String> cartItems = prefs.getStringList('cart') ?? [];
  //   setState(() {
  //     heart.clear();
  //     for (int i = 0; i < bookDetail.length; i++) {
  //       String bookJson = jsonEncode({
  //
  //         'imagePath': bookDetail[i]['image']!,
  //         'name': bookDetail[i]['title']!,
  //         'Info': bookDetail[i]['Data']!,
  //       });
  //       if (cartItems.contains(bookJson)) {
  //         heart.add(i);
  //       }
  //     }
  //   });
  // }
  //
  // Future<void> _toggleFavorite(BuildContext context, int index) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   List<String> cartItems = prefs.getStringList('cart') ?? [];
  //
  //   String bookJson = jsonEncode({
  //
  //     'imagePath': bookDetail[index]['image']!,
  //     'name': bookDetail[index]['title']!,
  //     'Info': bookDetail[index]['Data']!,
  //   });
  //
  //   bool isFavorite = cartItems.contains(bookJson);
  //   setState(() {
  //     if (isFavorite) {
  //       cartItems.remove(bookJson);
  //       heart.remove(index);
  //     } else {
  //       cartItems.add(bookJson);
  //       heart.add(index);
  //     }
  //   });
  //
  //   await prefs.setStringList('cart', cartItems);
  //   await _syncFavorites();
  //
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       backgroundColor: Color(0xff243642),
  //       content: Text(
  //         isFavorite ? "Removed from favorites" : "Added to favorites",
  //         style: TextStyle(
  //           color: Colors.white,
  //           fontWeight: FontWeight.w700,
  //           fontSize: 17,
  //         ),
  //       ),
  //       duration: Duration(seconds: 1),
  //     ),
  //   );
  // }
  //
  // Future<void> _syncFavorites() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   List<String> cartItems = prefs.getStringList('cart') ?? [];
  //   await prefs.setStringList(
  //     'savedItems',
  //     cartItems,
  //   ); // Sync with Favorite Page
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade800,

      body: SingleChildScrollView(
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
                top: 40,
                left: 20,
                child: RichText(
                  text: TextSpan(
                    text: 'What Are You\nReading',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
                    children: [
                      TextSpan(
                        text: ' today!!',
                        style: TextStyle(
                          fontSize: 45,
                          fontWeight: FontWeight.w900,
                          color: Colors.blueGrey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 150,
                left: 20,
                right: 10,
                bottom: 2200,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: bookDetail.length,
                  itemBuilder: (context, index) {
                    final book = bookDetail[index];
                    return SizedBox(
                      width: 220,
                      child: Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              alignment: Alignment.topRight,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(15),
                                  ),

                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(book['image']!),
                                      ),
                                    ),
                                    height: 210,
                                    width: 230,
                                    margin: EdgeInsets.only(
                                      top: 10,
                                      right: 0,
                                      bottom: 20,
                                    ),
                                  ),
                                ),
                                // Positioned(
                                //   right: 10,
                                //   top: 45,
                                //   child: Column(
                                //     children: [
                                //       IconButton(
                                //         onPressed: () =>
                                //             _toggleFavorite(context, index),
                                //         icon: heart.contains(index)
                                //             ? Icon(
                                //                 CupertinoIcons
                                //                     .heart_circle_fill,
                                //                 color: Color(0xffB01E15),
                                //                 size: 35,
                                //               )
                                //             : Icon(
                                //                 CupertinoIcons.heart_circle,
                                //                 size: 25,
                                //                 color: Theme.of(
                                //                   context,
                                //                 ).unselectedWidgetColor,
                                //               ),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 0,
                              ),
                              child: Text(
                                book['title']!,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Text(book['author']!),
                            ),

                            SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailPage(bookData: book,),
                                      ),
                                    );
                                  },style: TextButton.styleFrom(iconSize: 30),
                                  child: Text('Details',style: TextStyle(color: Colors.black,fontSize: 20),),
                                ),

                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    elevation: 2.5,
                                    backgroundColor:Colors.blueGrey.shade600,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(30),
                                        topRight: Radius.circular(0),
                                        bottomRight: Radius.circular(15),
                                        bottomLeft: Radius.circular(0),
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'Read',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              Positioned(
                top: 575,
                left: 10,
                child: Container(
                  height: 250,
                  width: 373,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                    color: Colors.white,
                  ),
                ),
              ),
              Positioned(
                top: 600,
                right: 15,

                child: Container(
                  height: 200,
                  width: 135,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    image: DecorationImage(
                      image: AssetImage('assets/images/apj.jpg'),
                      fit: BoxFit.fill,
                      opacity: 1,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 600,
                left: 33,
                child: RichText(
                  text: TextSpan(
                    text: ' Published in 1999.\n\n',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.w100,
                    ),

                    children: [
                      TextSpan(
                        text: 'The Wings Of Fire \n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: 'Dr APJ Abdul Kalam\n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                      TextSpan(
                        text:
                            'This book is being released \nat a time when Indias \ntechnological endeavours, \nto assert its sovereignty and \nstrengthen its security, \narequestioned by many in the \nworld.\n',
                        style: TextStyle(
                          color: Colors.black45,
                          fontSize: 15,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 510,
                left: 100,
                child: RichText(
                  text: TextSpan(
                    text: 'Best Of ',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
                    children: [
                      TextSpan(
                        text: 'The Day',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          color: Colors.blueGrey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                top: 860,
                left: 10,
                right: 10,

                child: SizedBox(
                  height: 250,
                  width: 300,
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),

                    child: CarouselSlider(
                      options: CarouselOptions(
                        height: 300,
                        aspectRatio: 16 / 10,
                        viewportFraction: 0.45,
                        enableInfiniteScroll: true,
                        autoPlay: true,
                        autoPlayInterval: Duration(seconds: 3),
                        autoPlayAnimationDuration: Duration(milliseconds: 700),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: true,
                        enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                        enlargeFactor: 0.5,
                        scrollDirection: Axis.horizontal,
                      ),
                      items: _assetImage.map((arrasset) {
                        return Container(
                          margin: EdgeInsets.all(5.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.all(
                              Radius.circular(5.0),
                            ),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => VGK(),
                                  ),
                                );
                              },
                              child: Image.asset(
                                arrasset,
                                fit: BoxFit.cover,
                                width: 250,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),

              Positioned(
                top: 1130,
                left: 30,
                child: RichText(
                  text: TextSpan(
                    text: 'More Book ',
                    style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(
                        text: 'To Read',
                        style: TextStyle(
                          fontSize: 35,

                          color: Colors.blueGrey.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                top: 1200,
                left: 10,
                child: Container(
                  height: 250,
                  width: 373,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                    color: Colors.white,
                  ),
                ),
              ),
              Positioned(
                top: 1225,
                right: 15,

                child: Container(
                  height: 200,
                  width: 135,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    image: DecorationImage(
                      image: AssetImage('assets/images/apj.jpg'),
                      fit: BoxFit.fill,
                      opacity: 1,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 1220,
                left: 33,
                child: RichText(
                  text: TextSpan(
                    text: ' Published in 1999.\n\n',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.w100,
                    ),

                    children: [
                      TextSpan(
                        text: 'The Wings Of Fire \n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: 'Dr APJ Abdul Kalam\n',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                      TextSpan(
                        text:
                            'This book is being released \nat a time when Indias \ntechnological endeavours, \nto assert its sovereignty and \nstrengthen its security, \narequestioned by many in the \nworld.\n',
                        style: TextStyle(
                          color: Colors.black45,
                          fontSize: 15,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                    ],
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


