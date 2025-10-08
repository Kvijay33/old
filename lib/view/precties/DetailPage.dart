import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DetailPage extends StatefulWidget {
  final Map<String, String> bookData;

  DetailPage({required this.bookData});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    checkIfLiked();
  }


  Future<void> checkIfLiked() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList('cart') ?? [];

    setState(() {
      isLiked = favorites.any((item) {
        Map<String, dynamic> data = jsonDecode(item);
        return data['id'] == widget.bookData['id'];
      });
    });
  }

  Future<void> toggleLike() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList('cart') ?? [];

    if (isLiked) {
      // Remove item
      favorites.removeWhere((item) {
        Map<String, dynamic> data = jsonDecode(item);
        return data['id'] == widget.bookData['id'];
      });

      setState(() {
        isLiked = false;
      });
    }
    else {
    // Add item
    Map<String, String> book = {
    'id': widget.bookData['id'] ?? '',
    'name': widget.bookData['title'] ?? '',
    'imagePath': widget.bookData['image'] ?? '',
    };

    favorites.add(jsonEncode(book));

    setState(() {
    isLiked = true;
    });
    }

    await prefs.setStringList('cart', favorites);

    // Optional feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isLiked ? 'Added to favorites' : 'Removed from favorites',
        ),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.bookData;

    return Scaffold(
      backgroundColor: Colors.blueGrey.shade600,
      appBar: AppBar(
        title: Text(book['title'] ?? 'Detail'),backgroundColor: Colors.blueGrey.shade600,

        actions: [

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(
                isLiked ? Icons.favorite : Icons.favorite_border,
                color: isLiked ? Colors.red : Colors.black,
              ),
              onPressed: toggleLike,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SizedBox(
          height: 1000,
          child: Stack(fit: StackFit.expand,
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

              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Image.asset(book['image'] ?? '', height: 270,),
                  ),
                  SizedBox(height: 20),
                  Text(
                    book['title'] ?? '',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'By : ${book['author'] ?? ''}',
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(height: 20),
                  Text(
                    ' About  : ${book['title'] ?? ''}',
                    style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                       book['Data'] ?? '',
                      style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),

        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blue,
        isExtended: true,
        elevation:15,
        onPressed: () {},
        icon: Icon(Icons.read_more,color: Colors.black26,),
        label: Text('Read more',style: TextStyle(color: Colors.white,fontSize: 20),),


      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

    );
  }

}
