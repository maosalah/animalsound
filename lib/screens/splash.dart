import 'dart:async';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:flutter/material.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
        Duration(seconds: 3),
        () => Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (BuildContext context) => HomeScreen())));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: 

        Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                //  border: Border.all(color: Colors.blueAccent)),
                // border: Border.all(color: Colors.blueAccent)),
                image: DecorationImage(
                  image: AssetImage( "assets/splash.jpg",),
                  fit: BoxFit.cover,
                ),
              ),

        child: Center(
          child:       Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                  ShadowText(
                    "Animals",
                    style: TextStyle(
                        fontFamily: "CrushShine",
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        color: Colors.red[200]),
                  ),
                  ShadowText(
                    "Sound",
                    style: TextStyle(
                        fontFamily: "CrushShine",
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        color: Colors.yellow[200]),
                  ),
                  ],),
        )
        // child: Image.asset('assets/splash.png'),
      ),
    );
  }
}
