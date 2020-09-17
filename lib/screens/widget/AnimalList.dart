import 'dart:math';

import 'package:animals_sounds/models/animals.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';

import 'dart:io' as io;

class AnimalList extends StatefulWidget {
  AnimalList({Key key, this.animals}) : super(key: key);
  final List<Animal> animals;
  @override
  _AnimalListState createState() => _AnimalListState();
}

class _AnimalListState extends State<AnimalList> {
  Tween<double> _tween = Tween(begin: 0.75, end: 2);
                 AudioCache audioCache = AudioCache();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        minimum: const EdgeInsets.all(20.0),
        child: Column(children: _listAnimals()));
  }

  List<Widget> _listAnimals() {
    List<Widget> list = new List();

    for (var i = 0; i < widget.animals.length; i += 2) {
      Random random = new Random();
      final width = MediaQuery.of(context).size.width - 40.5;
      final maxWith = width / 3;
      final minWith = width / 3;
      final _firstWidth = random.nextInt(maxWith.floor()) + minWith;
      final _secWidth = width - _firstWidth;

      list.add(Row(
        children: [
          Bounce(
            duration: Duration(milliseconds: 600),
            onPressed: () {
                print("aaaaaaaa");
                print(widget.animals[i].sound);
                        print(widget.animals[i].name);
                  audioCache.play(widget.animals[i].sound);
            },
            child: Container(
              width: _firstWidth.roundToDouble(),
              // height: 300.0,
              padding: const EdgeInsets.all(0),
              child: Column(
                children: <Widget>[
                  Image.asset(
                    widget.animals[i].image,
                    height: 200,
                  ),
                  Text(
                    widget.animals[i].name,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0),
                  ),
                ],
              ),
              // color: Colors.teal[100],
            ),
          ),

          // SizedBox(width: 20,),
           Bounce(
            duration: Duration(milliseconds: 600),
            onPressed: () {
              // audioCache.
                audioCache.play(widget.animals[i + 1].sound);
            },
            child: Container(
            width: _secWidth,
            // height: 300.0,
            padding: const EdgeInsets.all(0),
            child: Column(
              children: <Widget>[
                Image.asset(
                  widget.animals[i + 1].image,
                  height: 200,
                ),
                Text(
                  widget.animals[i + 1].name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0),
                ),
              ],
            ),
            ),
            // color: Colors.teal,
          )
        ],
      ));
    }

    return list;
  }
}
