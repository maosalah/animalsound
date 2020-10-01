import 'dart:math';

import 'package:animals_sounds/models/animals.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';

class AnimalList extends StatefulWidget {
  AnimalList(
      {Key key,
      this.animals,
      this.sound,
      this.audioCache,
      this.player,
      this.stopPlayer,
      this.startPlay})
      : super(key: key);
  AudioCache audioCache;
  AudioPlayer player;
  final Function stopPlayer;
  final Function startPlay;

  final List<Animal> animals;
  final String sound;
  @override
  _AnimalListState createState() => _AnimalListState();
}

class _AnimalListState extends State<AnimalList> {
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
      final halfWith = (width / 2) - 50;

      final _firstWidth = random.nextInt(maxWith.floor()) + minWith;
      final _secWidth = width - _firstWidth;

      list.add(Row(
        children: [
          Bounce(
            duration: Duration(milliseconds: 600),
            onPressed: () async {
              // if (widget.player != null) widget.player.stop();
              // if(widget.sound =="sound")
              //   widget.stopPlayer();
              // widget.player = await widget.audioCache.play(widget.animals[i].sound);
              widget.startPlay(widget.animals[i].sound);
              // audioCache.play(widget.animals[i].sound);
            },
            child: Container(
              padding: const EdgeInsets.all(20),
              // color: Colors.amberAccent,
              decoration: BoxDecoration(
                color: Colors.white38,
                borderRadius: BorderRadius.circular(5),
              ),

              child: Container(
                width: halfWith, // _firstWidth.roundToDouble(),
                // height: 300.0,
                padding: const EdgeInsets.all(0),
                child: Column(
                  children: <Widget>[
                    Image.asset(
                      widget.animals[i].image,
                      width: halfWith,
                      height: halfWith,
                    ),
                    Text(
                      widget.animals[i].name,
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18.0),
                    ),
                  ],
                ),
                // color: Colors.teal[100],
              ),
            ),
          ),
          SizedBox(
            width: 20,
          ),
          Bounce(
            duration: Duration(milliseconds: 600),
            onPressed: () async {
              widget.startPlay(widget.animals[i + 1].sound);
            },
            child: Container(
              padding: const EdgeInsets.all(20),
              // color: Colors.amberAccent,
              decoration: BoxDecoration(
                color: Colors.white38,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Container(
                width: halfWith, //_secWidth,

                // height: 300.0,
                padding: const EdgeInsets.all(0),
                child: Column(
                  children: <Widget>[
                    Image.asset(
                      widget.animals[i + 1].image,
                      width: halfWith,
                      height: halfWith,
                    ),
                    Text(
                      widget.animals[i + 1].name,
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18.0),
                    ),
                  ],
                ),
              ),
              // color: Colors.teal,
            ),
          ),
        ],
      ));

      list.add(
        SizedBox(
          height: 20,
        ),
      );
    }

    return list;
  }
}
