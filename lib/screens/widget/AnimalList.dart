import 'dart:math';

import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/AnimalNameList.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:animals_sounds/extention/string_extension.dart';
import 'package:flutter_tts/flutter_tts.dart';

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

  FlutterTts flutterTts = FlutterTts();
  dynamic languages;
  dynamic voices;
  String language;
  double volume = 1;
  double pitch = 1.0;
  double rate = 1;
  TtsState ttsState = TtsState.stopped;
  // bool speak= false;



Future _speak(String name) async{
    await flutterTts.setVolume(volume);
    await flutterTts.setSpeechRate(rate);
    await flutterTts.setPitch(pitch);
    await flutterTts.setVoice("en-us-x-sfg#female_2-local");

     if (name != null) {
      if (name.isNotEmpty) {
    var result = await flutterTts.speak(name);
    if (result == 1) setState(() => ttsState = TtsState.playing);
      }
    }
}

Future _stop() async{
    var result = await flutterTts.stop();
    if (result == 1) setState(() => ttsState = TtsState.stopped);
}




  @override
  void initState() {
      
 initTts();
    super.initState();
  }

  initTts() {
    flutterTts = FlutterTts();

    _getLanguages();

  _getVoices();
    flutterTts.setStartHandler(() {
      setState(() {
        print("Playing");
        ttsState = TtsState.playing;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        print("Complete");
        ttsState = TtsState.stopped;
      });
    });

    flutterTts.setCancelHandler(() {
      setState(() {
        print("Cancel");
        ttsState = TtsState.stopped;
      });
    });


    flutterTts.setErrorHandler((msg) {
      setState(() {
        print("error: $msg");
        ttsState = TtsState.stopped;
      });
    });
  }

  Future _getLanguages() async {
    languages = await flutterTts.getLanguages;
    if (languages != null) setState(() => languages);
  }

    Future _getVoices() async {
    voices = await flutterTts.getVoices;
    if (voices != null) setState(() => voices);
  }


  Future _getEngines() async {
    var engines = await flutterTts.getEngines;
    if (engines != null) {
      for (dynamic engine in engines) {
        print(engine);
      }
    }
  }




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
      final halfHeight =halfWith * 1.5;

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

              print("---------------");
              print(widget.animals[i+1].sound);
              print("---------------");

                if(widget.sound=="speak")
                       _speak(widget.animals[i].name);
                      else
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
                      height: halfHeight,
                    ),
                    Text(
                      widget.animals[i].name.capitalize(),
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16.0),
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
                      if(widget.sound=="speak")
                       _speak(widget.animals[i+1].name);
                      else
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
                      height: halfHeight,
                    ),
                    Text(
              
                      widget.animals[i + 1].name.capitalize(),
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16.0),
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
