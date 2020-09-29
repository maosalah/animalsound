import 'dart:async';
import 'dart:math';

import 'package:animals_sounds/screens/widget/AnimatedBalloon.dart';
import 'package:flutter/material.dart';

class TestScreen extends StatefulWidget {
  TestScreen({Key key}) : super(key: key);

  @override
  _TestScreenState createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  List<Widget> ballonAnimations = [];
  @override
  void initState() {
    
    super.initState();

  }

  Widget getballons() {
    final _random = new Random();
    // List randoms = []
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    for (var i = 0; i < 20; i++) {
      final left = _random.nextDouble() * width;
      final top = _random.nextDouble() * height * 2;

      setState(() {
        ballonAnimations.add(AnimatedBalloon(
          key: GlobalKey(),
          top: top,
          left: left,
          removeBalloon: this.removeBalloon,
        ));
      });
    }

  }

  void removeBalloon(Widget widget) {
    setState(() {
      ballonAnimations.remove(widget);
      // ballonAnimations.add(widget);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("test"),
          actions: [
            FlatButton(
              child:Text("test"),
              onPressed: (){
                    getballons();
              },
            )
          ],
        ),
        body:  Stack(
      children: ballonAnimations,
    ),
    );

  }
}
