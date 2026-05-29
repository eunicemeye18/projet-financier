import 'package:flutter/material.dart';

class SignInUp extends StatefulWidget {
  const SignInUp({super.key});

  @override
  State<SignInUp> createState() => _SignInUpState();
}

class _SignInUpState extends State<SignInUp> {
  final myGreen = Color.fromARGB(255, 1, 58, 3);
  final _formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: myGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.ac_unit, color: Colors.white),
                ),
                SizedBox(height: 12),
                Text(
                  "Sign up",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: myGreen,
                  ),
                ),
                Text(
                  "To sign to an account in the application, enter your email and password",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black.withValues(alpha: 0.5),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: TextEditingController(),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    prefixIconColor: myGreen,
                    hintText: "E-mail",
                    filled: true,
                    fillColor: Colors.grey.withValues(alpha: 0.2),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: TextEditingController(),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.security),
                    prefixIconColor: myGreen,
                    hintText: "Passeword",
                    filled: true,
                    fillColor: Colors.grey.withValues(alpha: 0.2),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot password ?",
                    style: TextStyle(
                      color: myGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: myGreen,
                    padding: EdgeInsets.only(left: 120, right: 120),
                  ),
                  child: Text(
                    "Continue",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.withValues(alpha: 0.02),
                    padding: EdgeInsets.only(left: 100, right: 100),
                  ),
                  child: Text(
                    "Create an account",
                    style: TextStyle(color: myGreen),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.withValues(alpha: 0.02),
                    padding: EdgeInsets.only(left: 100, right: 100),
                  ),
                  child: Text(
                    "Sign in with Apple",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Icon(Icons.apple);
                  },
                  
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.withValues(alpha: 0.02),
                    padding: EdgeInsets.only(left: 100, right: 100),
                  ),
                  child: Text(
                    "Sign in with Google",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.apple),
                  tooltip: "Sign in with Apple",
                ),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
