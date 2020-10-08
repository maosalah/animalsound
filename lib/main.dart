import 'package:animals_sounds/screens/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:animals_sounds/globals/bgm.dart';

void main() {
  runApp(MyApp());
  BGM.attachWidgetBindingListener();

}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
 
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
          SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      debugShowMaterialGrid: false,
      
      title: 'Animal Sounds',
      theme: ThemeData(      
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      
      home: SplashScreen(),
    );
  }
}