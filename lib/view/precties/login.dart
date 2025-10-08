import 'package:flutter/material.dart';
import 'package:vk/view/precties/lg.dart';


class vijaykanzariya extends StatefulWidget {
  const vijaykanzariya({super.key});

  @override
  State<vijaykanzariya> createState() => _vijaykanzariyaState();
}

class _vijaykanzariyaState extends State<vijaykanzariya> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Positioned(
            left: 200,
            height: 100,
            width: 180,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image(
                image: NetworkImage(
                  'http://wonderfulengineering.com/wp-content/uploads/2016/01/nature-wallpapers-8.jpg',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            left: 10,
            height: 100,
            width: 180,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image(
                image: NetworkImage(
                  'http://wonderfulengineering.com/wp-content/uploads/2016/01/nature-wallpapers-8.jpg',
                ),

                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 110,
            right: 10,
            height: 100,
            width: 130,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image(
                image: NetworkImage(
                  'http://wonderfulengineering.com/wp-content/uploads/2016/01/nature-wallpapers-8.jpg',
                ),

                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 10,
            top: 110,
            height: 100,
            width: 130,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image(
                image: NetworkImage(
                  'http://wonderfulengineering.com/wp-content/uploads/2016/01/nature-wallpapers-8.jpg',
                ),

                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 146,
            top: 110,
            height: 220,
            width: 100,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image(
                image: NetworkImage(
                  'http://wonderfulengineering.com/wp-content/uploads/2016/01/nature-wallpapers-8.jpg',
                ),

                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            left: 10,
            top: 220,
            height: 100,
            width: 130,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image(
                image: NetworkImage(
                  'http://wonderfulengineering.com/wp-content/uploads/2016/01/nature-wallpapers-8.jpg',
                ),

                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            top: 220,
            right: 10,
            height: 100,
            width: 130,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image(
                image: NetworkImage(
                  'http://wonderfulengineering.com/wp-content/uploads/2016/01/nature-wallpapers-8.jpg',
                ),

                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            top: 315,
            left: 20,
            height: 100,
            width: 300,
            child: Text(
              "Register",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
            ),
          ),

          Positioned(
            top: 370,
            left: 20,
            height: 100,
            width: 300,
            child: Text(
              "User Type : ",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w200),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 10, right: 10, top: 365),
            height: 100,
            width: 300,
            child: Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: Text('Traveler'),
                    value: 'traveler',
                    groupValue: selectedValue,
                    onChanged: (value) => setState(() => selectedValue = value),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: Text('Business'),
                    value: 'business',
                    groupValue: selectedValue,
                    onChanged: (value) => setState(() => selectedValue = value),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                ),
              ],
            ),
          ),

          Container(
            height: 50,
            width: 396,
            margin: EdgeInsets.only(left: 20, right: 20, top: 450, bottom: 70),

            child: TextField(
              decoration: InputDecoration(
                labelText: 'Email_Address',
                floatingLabelAlignment: FloatingLabelAlignment.start,
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),

          Container(
            height: 50,
            width: 396,
            margin: EdgeInsets.only(left: 20, right: 20, top: 510, bottom: 70),

            child: TextField(
              decoration: InputDecoration(
                labelText: 'Password',
                floatingLabelAlignment: FloatingLabelAlignment.start,

                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,

            children: [
              Container(
                margin: EdgeInsets.only(left: 200,right: 0,top: 0,bottom: 230),
                height: 30,
                width: 250,

                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => VGK()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    textStyle: TextStyle(fontSize: 20),
                    side: BorderSide(color: Colors.transparent, width: 2),
                  ),
                  child: Text(" Forgot Password?"),
                ),
              ),
            ],
          ),

          Row(
            children: [
              Container(
                height: 50,
                width: 20,
                margin: EdgeInsets.only(
                  left: 30,
                  right: 20,
                  top: 610,
                  bottom: 70,
                ),

                child: Checkbox(value: true, onChanged: (bool? value) {}),
              ),
            ],
          ),
          Container(
            height: 50,
            width: 300,
            margin: EdgeInsets.only(left: 60, right: 20, top: 625, bottom: 70),
            child: Text(
              "I Accept Skyview inc terms of service privacy and policy",
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,

            children: [
              Container(
                margin: EdgeInsets.only(left: 10, right: 10, bottom: 90),
                height: 50,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => VGK()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    textStyle: TextStyle(fontSize: 20),
                    backgroundColor: Colors.blue,
                    alignment: AlignmentDirectional(0, 0),
                  ),
                  child: Text("Sing_Up"),
                ),
              ),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,

            children: [
              Container(
                margin: EdgeInsets.only(bottom: 20,right: 10,left: 10),
                height: 50,

                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => VGK()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    textStyle: TextStyle(fontSize: 20),
                    side: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                  child: Text(" Login "),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
