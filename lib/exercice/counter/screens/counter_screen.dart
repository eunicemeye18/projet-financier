import 'package:flutter/material.dart';


class CounterSreen extends StatefulWidget {
  const CounterSreen({super.key});

  @override
  State<CounterSreen> createState() => _CounterSreenState();

}

class _CounterSreenState extends State<CounterSreen> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Accueil", style: TextStyle(color: Colors.white),), backgroundColor: Colors.deepPurple,),
      body: Center(child: Text("$counter", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blue,),),),
      floatingActionButton: FloatingActionButton(onPressed:(){
        setState(() {
          counter +=1;
        });
      }, child: Icon(Icons.add),),
    );

  }
}

 