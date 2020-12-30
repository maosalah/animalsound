import 'dart:async';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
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
        Duration(seconds: 7),
        () => Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (BuildContext context) => HomeScreen())));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            color: Colors.yellow,
              //  border: Border.all(color: Colors.blueAccent)),
              // border: Border.all(color: Colors.blueAccent)),
              // image: DecorationImage(
              //   image: AssetImage( "assets/splash.jpg",),
              //   fit: BoxFit.cover,
              // ),
              ),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

Image.asset("assets/logo.png", width: 300,),
                  SizedBox(
                  width: 250.0,
              child: TextLiquidFill(
                    text: 'Animals',
                    waveColor: Colors.red,
                    boxBackgroundColor: Colors.yellow,
                    textStyle: TextStyle(
                      fontSize: 50.0,
                      fontWeight: FontWeight.bold,
                        fontFamily: "CrushShine",
                    ),
                    boxHeight: 100.0,
                  ),
                  ),
             
                SizedBox(
                  
                  width: 250.0,
              child: TextLiquidFill(
                    text: 'Sound',
                    waveColor: Colors.green[900],
                    boxBackgroundColor: Colors.yellow,
                    textStyle: TextStyle(
                      fontSize: 50.0,
                      fontWeight: FontWeight.bold,
                        fontFamily: "CrushShine",
                    ),
                    boxHeight: 100.0,
                  ),
                ),
                // ShadowText(
                //   "Animals",
                //   style: TextStyle(
                //       fontFamily: "CrushShine",
                //       fontSize: 50,
                //       fontWeight: FontWeight.bold,
                //       color: Colors.red[200]),
                // ),
                // ShadowText(
                //   "Sound",
                //   style: TextStyle(
                //       fontFamily: "CrushShine",
                //       fontSize: 50,
                //       fontWeight: FontWeight.bold,
                //       color: Colors.yellow[200]),
                // ),
              ],
            ),
          )
          // child: Image.asset('assets/splash.png'),
          ),
    );
  }
}
