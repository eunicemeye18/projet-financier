import 'package:flutter/material.dart';

class FacebookForms extends StatefulWidget {
  const FacebookForms({super.key});

  @override
  State<FacebookForms> createState() => _FacebookFormsState();
}

class _FacebookFormsState extends State<FacebookForms> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(""),
        backgroundColor: Colors.black,
        leading: Icon(Icons.arrow_back, color: Colors.white,),
      ),
      body: Form(child: 
      Center(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(onPressed: (){}, 
              icon: Icon(Icons.facebook), 
              iconSize: 80,
              color: Colors.white,
              padding: EdgeInsets.only(bottom: 80),
              ),
              TextFormField(
                controller: TextEditingController(),
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  // hintText: "Numéro mobile ou e-mail",
                  // hintStyle: TextStyle(color: Colors.white),
                  labelText: "Numéro mobile ou e-mail",
                  labelStyle: TextStyle(color: Colors.white),
                  suffixIcon: Icon(Icons.error),
                  suffixIconColor: Colors.white,
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 2)),
                  border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 1)),          
                ),
              ),
              TextFormField(
                controller: TextEditingController(),
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  // hintText: "Mot de passe",
                  // hintStyle: TextStyle(color: Colors.white),
                  labelText: "Mot de passe",
                  labelStyle: TextStyle(color: Colors.white),
                  suffixIcon: Icon(Icons.visibility_off),
                  suffixIconColor: Colors.white,
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 2)),
                  border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 1)),
          
                )
              ),
              ElevatedButton(onPressed: (){}, 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.only(left: 120, right: 120),
              ),
              child: 
              Text("Se connecter", 
              style: 
              TextStyle(color: Colors.white),
              ),
              ),
              TextButton(onPressed: (){}, child: Text("Mot de passe oublié ?", style: TextStyle(color: Colors.white),))
            ],
            
          ),
        ),
      ),
      ),
      bottomNavigationBar: 
      ElevatedButton(
        onPressed: (){}, 
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          padding: EdgeInsets.only(left: 80, right: 80),
          side: BorderSide(color: Colors.blue, width: 1.5)
        ),
        child: Text("Créer un nouveau compte", style: TextStyle(color: Colors.blue),)
      )
    
    );
  }
}