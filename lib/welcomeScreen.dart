import 'package:flutter/material.dart';

import 'loginScreen.dart';
import 'signupScreen.dart';
class Welcome_Screen extends StatelessWidget {
  const Welcome_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Welcome'),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        backgroundColor: Colors.blueGrey,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(onPressed:(){
                Navigator.push(context, MaterialPageRoute(builder: (c)=>LoginScreen()));
                } , child: Text('Login')),
              SizedBox(
                height: 10,
              ),
              ElevatedButton(onPressed:(){
                Navigator.push(context, MaterialPageRoute(builder: (c)=>SignupScreen()));
              } , child: Text('Signup')),
              SizedBox(
                height: 10,
              ),

            ],
          ),
        ),
      ),
    );
  }
}