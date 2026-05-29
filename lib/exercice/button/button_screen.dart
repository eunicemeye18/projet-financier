import 'package:flutter/material.dart';


class ButtonScreen extends StatefulWidget {
  const ButtonScreen({super.key});


  @override
  State<ButtonScreen> createState() => _ButtonScreenState();
}


class _ButtonScreenState extends State<ButtonScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                // foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  // borderRadius: BorderRadius.all(Radius.circular(60)),
                  // borderRadius: BorderRadius.circular(60),
                  // borderRadius: BorderRadius.only(
                  //   topLeft: Radius.zero,
                  //   bottomRight: Radius.circular(0),
                  //   topRight: Radius.circular(60),
                  //   bottomLeft: Radius.circular(60),
                  // ),
                  // borderRadius: BorderRadius.vertical(
                  //   bottom: Radius.circular(10),
                  //   top: Radius.circular(50),
                  // ),
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(10),
                    right: Radius.circular(50),
                  ),
                ),
              ),
              onPressed: () {},
              child: Text(
                "Ceci est un ElevatedButton",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.person),
              iconAlignment: IconAlignment.end,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                // foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  // borderRadius: BorderRadius.all(Radius.circular(60)),
                  // borderRadius: BorderRadius.circular(60),
                  // borderRadius: BorderRadius.only(
                  //   topLeft: Radius.zero,
                  //   bottomRight: Radius.circular(0),
                  //   topRight: Radius.circular(60),
                  //   bottomLeft: Radius.circular(60),
                  // ),
                  // borderRadius: BorderRadius.vertical(
                  //   bottom: Radius.circular(10),
                  //   top: Radius.circular(50),
                  // ),
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(10),
                    right: Radius.circular(50),
                  ),
                ),
              ),
              label: Text("Ceci est un ElevatedButton.icon"),
              onPressed: () {},
            ),
            SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {},
              child: Text("Ceci est un OutlinedButton"),
            ),
            SizedBox(height: 20),
            TextButton(onPressed: () {}, child: Text("Ceci est un TextButton")),
            SizedBox(height: 20),
            IconButton(onPressed: () {}, icon: Icon(Icons.person)),
          ],
        ),
      ),
    );
  }
}


