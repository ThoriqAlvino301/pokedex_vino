import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokédex-ThoriqAlvino-9E',

      
      theme: ThemeData(
        primaryColor: Colors.white,
        fontFamily: 'Montserrat', 
      ),

      home: HomePage(),
    );
  }
}