

import 'package:animals_sounds/commun.dart';
import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/AnimalList.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Index extends StatefulWidget {
  Index(
      {Key key,
      this.mainAudioCache,
      this.mainPlayer,
      this.startPlayer,
      this.stopPlayer,
       this.incriment
      })
      : super(key: key);
  final AudioPlayer mainPlayer;
  final AudioCache mainAudioCache;
  Function stopPlayer;
  Function incriment;
  Function startPlayer;
  @override
  _IndexState createState() => _IndexState();
}

class _IndexState extends State<Index> {
  List allWidgets = new List<Widget>();
  AudioCache audioCache = AudioCache();
  AudioPlayer player = AudioPlayer(mode: PlayerMode.LOW_LATENCY);
  bool speak = false;
  List<Animal> _animals = List<Animal>();
  bool start = true;
  @override
  void initState() {
    final Commun commun = new Commun();
    commun.getAllAnimals(context).then((animals) {
      setState(() {
        _animals = animals;
        _animalsPages();
      });
    });

    super.initState();
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          //  border: Border.all(color: Colors.blueAccent)),
          // border: Border.all(color: Colors.blueAccent)),
          image: DecorationImage(
            image: AssetImage("assets/soundsbg.jpg"),
            fit: BoxFit.cover,
          ),
          // color: Colors.lightGreen[700],
        ),
        child: Stack(children: [
          Positioned(
            top: 20,
            left: 0,
            width: MediaQuery.of(context).size.width,
            height: 100,
            child: Container(
              height: 100,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FancyButton(
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                    ),
                    size: 30,
                    color: Colors.red,
                    onPressed: () {

                      Navigator.pop(context);
                      widget.incriment();
                    },
                  ),
                  Center(
                      child: ShadowText("Sounds",
                          style: TextStyle(
                              fontFamily: "CrushShine",
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.black))),
                  FancyButton(
                    child: Icon(
                      (widget.mainPlayer.state.toString() ==
                              "AudioPlayerState.PLAYING")
                          ? Icons.volume_up
                          : Icons.volume_off,
                      color: Colors.white,
                    ),
                    size: 30,
                    color: Colors.blueGrey,
                    onPressed: () {
                      if (widget.mainPlayer.state.toString() ==
                          "AudioPlayerState.PLAYING")
                        widget.stopPlayer();
                      else
                        widget.startPlayer();

                      setState(() {
                        widget.mainPlayer.state = widget.mainPlayer.state;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 80,
            left: 0,
            width: MediaQuery.of(context).size.width,
            height: 100,
            child: Container(
              height: 100,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // FancyButton(
                  //   child: Icon(
                  //     Icons.arrow_back_ios,
                  //     color: Colors.white,
                  //   ),
                  //   size: 30,
                  //   color: Colors.red,
                  //   onPressed: () {
                  //     Navigator.pop(context);
                  //   },
                  // ),
                  // SizedBox(
                  //   width: 30,
                  // ),
                  FancyButton(
                    child: Image.asset(
                      "assets/speak.png",
                      width: 20,
                      color: Colors.white,
                    ),

                    // Icon(
                    //   Icons.volume_off,
                    //   color: Colors.white,
                    // ),
                    size: 40,
                    color: speak ? Colors.purpleAccent : Colors.purple,
                    onPressed: () {
                      setState(() {
                        speak = !speak;
                        stopPlayer();
                        _animalsPages();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 150,
            left: 0,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height - 100,
            child: PageView(pageSnapping: true, children: allWidgets),
          ),
        ]),
      ),
    );
  }

 _animalsPages() {
    // print(animals);
    final countPerPage = 4;
    List widgets = new List<Widget>();
    // widgets.add(Text("aaaa"));
    final pageCount = _animals.length / countPerPage;

    for (var i = 0; i < pageCount.ceil(); i++) {
      // _animalsPart.clear();
      List<Animal> _animalsPart = List<Animal>();
      for (var j = 0; j < countPerPage; j++) {
        if (j + (i * 4) < _animals.length)
          _animalsPart.add(_animals[j + (i * countPerPage)]);
      }

      final AnimalList _animalList = new AnimalList(
        animals: _animalsPart,
        sound: speak ? "speak" : "sound",
        player: this.player,
        audioCache: this.audioCache,
        stopPlayer: this.stopPlayer,
        startPlay: this.startPlay,
      );

      widgets.add(_animalList);
    }

    setState(() {
      allWidgets = widgets;
    });

    // return widgets;
  }

  void stopPlayer() {
    if (player != null) player.stop();
  }

  Future<void> startPlay(String name) async {
    this.stopPlayer();
    player = await audioCache.play(name);
  }
}
