import 'package:flutter/material.dart';

// So how flutter app works is home is the base kinda like scafflod
// can nest the elements like div using child: ATTRIBUTE
// try to look it like a css code
void main() {
  runApp(MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[900],
        title: Text('I Am Rich'),
      ),
      body: Center(
        child: Image(
          image: AssetImage('images/diamond.png'),
        ),
      ),
    ),
  ));
}
