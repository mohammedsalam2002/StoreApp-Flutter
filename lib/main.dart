import 'package:flutter/material.dart';
import 'package:stor_project/screens/splash.dart';
 
void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      title: 'OpenFashion',
      home: Splash(),
      debugShowCheckedModeBanner: false,
    );
  }

}
