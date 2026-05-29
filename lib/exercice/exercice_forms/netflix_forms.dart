import 'package:flutter/material.dart';

class NetflixForms extends StatefulWidget {
  const NetflixForms({super.key});

  @override
  State<NetflixForms> createState() => _NetflixFormsState();
}

class _NetflixFormsState extends State<NetflixForms> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 67, 15, 15),
      appBar: AppBar(
        elevation: 15,
        title: Text(
          "Netflix",
          style: TextStyle(color: const Color.fromARGB(255, 197, 1, 1), fontSize: 50),
        ),
      ),
      body: Form(
        key: _formKey,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Saisissez vos informations pour vous identifier",
                  style: TextStyle(fontSize: 30, color: Colors.white),
                ),
                TextFormField(controller: _textEditingController,style: TextStyle(color: Colors.white), decoration: InputDecoration( border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 1.5)),focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 2)), hintText: "E-mail ou numéro de mobile", labelText: "E-mail ou numéro de mobile", hintStyle: TextStyle(color: Colors.white),labelStyle: TextStyle(color: Colors.white), filled: true, fillColor: const Color.fromARGB(255, 20, 0, 0)),),
                ElevatedButton(onPressed: (){
                  setState(() {

                  });
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(0),
                  ),
                  backgroundColor: const Color.fromARGB(217, 190, 16, 4),
                  padding: EdgeInsets.only(left: 125, right: 125),
                ),
                child: Text("Continuer", style: TextStyle(color: Colors.white,)),
                
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
