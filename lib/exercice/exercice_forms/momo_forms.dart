import 'package:flutter/material.dart';

class MomoForms extends StatefulWidget {
  const MomoForms({super.key});

  @override
  State<MomoForms> createState() => _MomoFormsState();
}

class _MomoFormsState extends State<MomoForms> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(155, 0, 79, 112),
      appBar: AppBar(
        title: Text("MTN"),
      ),
      body: Form(
        child: Container(
          margin: EdgeInsets.only(top: 80, bottom: 80),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 25, bottom: 25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Y'ello Phathutshedzo", style: TextStyle(color: Colors.white, fontSize: 15),),
                  TextFormField(
                    controller: TextEditingController(),
                    cursorColor: Colors.black,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "PIN",
                      labelStyle: TextStyle(color: Colors.white),
                      suffixIcon: Icon(Icons.visibility_off),
                      suffixIconColor: Colors.white,
                      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white,))
                    ),
                  ),
                  TextButton(onPressed: (){}, child: Text("Forgot PIN ?",style: TextStyle(color: Colors.white), textDirection: TextDirection.ltr,),
                  ),
                  ElevatedButton(onPressed: (){}, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.only(left: 120, right: 120),
                  ),
                  child: 
                  Text("SIGN IN", 
                  style: TextStyle(color: Colors.black),)
                  ),
                  Text("Switch account", style: TextStyle(color: Colors.white, fontSize: 15),),
                  Text("By using this app you agree to our T&Cs", style: TextStyle(color: Colors.white, fontSize: 18),),
                  IconButton(onPressed: (){},
                  style: IconButton.styleFrom(backgroundColor: Colors.amber),
                   icon: Icon(Icons.call, size: 40,)),
                  Text("Contact us",style: TextStyle(color: Colors.white, fontSize: 25)),
                ],
              ),
            ),
          ),
        ),
      ),
      
    );
  }
}