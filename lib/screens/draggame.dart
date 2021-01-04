import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:animals_sounds/commun.dart';
import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/AnimalNameList.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

AudioCache plyr = AudioCache();

// ignore: must_be_immutable
class ColorGame extends StatefulWidget {
  ColorGame(
      {Key key,
      this.mainAudioCache,
      this.mainPlayer,
      this.startPlayer,
      this.stopPlayer,
      this.incriment})
      : super(key: key);
  final AudioPlayer mainPlayer;
  final AudioCache mainAudioCache;
  Function stopPlayer;
  Function startPlayer;
  Function incriment;
  createState() => ColorGameState();
}

class ColorGameState extends State<ColorGame> {
  /// Map to keep track of score
  int gamesPlayed = 0;

  final Map<String, bool> score = {};
  List<Animal> _animals = List<Animal>();
  FlutterTts flutterTts = FlutterTts();
  dynamic languages;
  dynamic voices;
  String language;
  double volume = 1;
  double pitch = 1.0;
  double rate = 1;
  TtsState ttsState = TtsState.stopped;
  ConfettiController _controller;
  double gItemHeight = 0;
  double gItemWidth = 0;
  bool start = false;

  /// Choices for game
  final Map choices = {};
  List<Widget> choicesDrag = [];
  List<Widget> choicesDragShow = [];
  List<Widget> choicesOptions = [];

  Future _speak(String name) async {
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

  // Future _stop() async {
  //   var result = await flutterTts.stop();
  //   if (result == 1) setState(() => ttsState = TtsState.stopped);
  // }

  @override
  void initState() {
    _controller = new ConfettiController(
      duration: new Duration(seconds: 4),
    );

    final Commun commun = new Commun();
    commun.getAllAnimals(context).then((animals) {
      setState(() {
        _animals = animals;
        _animals.shuffle();

        for (var i = 0; i < 12; i++) {
          choices[_animals[i].image] = _animals[i].image;
        }
      });
      _getoptionList();
      _dragableList();
      // score.clear();
    });

    initTts();

    super.initState();
  }

  @override
  void dispose() {
    // player.dispose();
    // _controller.dispose();
    super.dispose();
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

  // Future _getEngines() async {
  //   var engines = await flutterTts.getEngines;
  //   if (engines != null) {
  //     for (dynamic engine in engines) {
  //       print(engine);
  //     }
  //   }
  // }

  // Random seed to shuffle order of items.
  int seed = 0;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    final double itemHeight = (size.height - 24) / 5;
    final double itemWidth = size.width / 2;
    gItemHeight = itemHeight;
    gItemWidth = itemWidth;
    print(itemWidth / itemHeight);
    return Stack(
      children: [
        Scaffold(
          body: Container(
              // height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                //  border: Border.all(color: Colors.blueAccent)),
                // border: Border.all(color: Colors.blueAccent)),
                image: DecorationImage(
                  image: AssetImage("assets/matchin.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    // top: 20,
                    // left: 0,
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
                                widget.incriment(false);
                              Navigator.pop(context);
                            
                            },
                          ),
                          Center(
                              child: ShadowText("Matching",
                                  style: TextStyle(
                                      // fontFamily: "Chlorinh",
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
                                widget.mainPlayer.state =
                                    widget.mainPlayer.state;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    // padding: const EdgeInsets.all(20),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            // fit: FlexFit.tight,

                            // flex: Flex,
                            // child: Container(

                            height: size.height / 2 + 20,
                            child: GridView.count(
                                childAspectRatio: (itemWidth / itemHeight),
                                shrinkWrap: true,
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                children: choicesOptions),
                            // ),
                          ),
                          Expanded(
                            //  fit: FlexFit.tight,
                            child: Stack(children: choicesDragShow),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
              // ],
              // ),
              ),
        ),
        if (start)
          Positioned(
            top: 250,
            left: MediaQuery.of(context).size.width / 2,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height - 300,
            child: ConfettiWidget(
              blastDirectionality: BlastDirectionality.explosive,
              confettiController: _controller,
              particleDrag: 0.05,
              emissionFrequency: 0.05,
              numberOfParticles: 60,
              gravity: 0.1,
              shouldLoop: false,
              colors: [
                Colors.green,
                Colors.red,
                Colors.yellow,
                Colors.blue,
                Colors.cyan,
                Colors.indigoAccent,
              ],
            ),
          ),
      ],
    );
  }

  void removeImage(_key) {
    // for (var item in choicesDragShow) {
    //   print("====+++======_____================");
    //   print(item.key);
    //   print("====+++======_____================");

    // }
    choicesDragShow
        .removeWhere((item) => item.key == _key); //Key("index_$index"));
    // choicesDragShow.removeLast();
    // setState(() {
    //   choicesDrag.removeLast();
    //   if (choicesDrag.length > 0) choicesDragShow.add(choicesDrag.last);
    // });
  }

  // ignore: missing_return
  _getoptionList() {
    setState(() {
      choicesOptions.clear();
      choicesOptions = choices.keys
          .map((emoji) => _buildDragTarget(emoji))
          .toList()
            ..shuffle(Random(seed));
    });
  }

  _dragableList() {
    setState(() {
      choicesDrag.clear();
      choicesDrag = choices.keys.map((emoji) {
        final _key = UniqueKey();
        return Positioned(
          key: _key,
          top: Random().nextInt(20) + 40.0,
          left: Random().nextInt(20) + 90.0,
          child: Container(
            child: Transform.rotate(
              angle: (Random().nextInt(3) - 3.0) / 10,
              child: Draggable<String>(
                data: emoji,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  padding: const EdgeInsets.all(5),
                  height: 100,
                  width: 100,
                  child: Image.asset(
                    choices[emoji],
                    height: gItemHeight,
                    width: gItemWidth,
                  ),
                ),
                feedback: Container(
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: Image.asset(
                    choices[emoji],
                    height: 100,
                    width: 100,
                  ),
                ),
                childWhenDragging: Container(),
                onDragCompleted: () {
                  removeImage(_key);
                },
                onDraggableCanceled: (velocity, offset) {
                  plyr.play('audio/errorQuiz.mp3');
                },
              ),
            ),
          ),
        );
      }).toList();

      choicesDrag.shuffle();

      // choicesDragShow.add(choicesDrag.last);
      choicesDragShow.insertAll(0, choicesDrag);
    });
  }

  Widget _buildDragTarget(emoji) {
    return DragTarget<String>(
      builder: (BuildContext context, List<String> incoming, List rejected) {
        if (score[emoji] == true) {
          return InkWell(
            onTap: () {
              _speak(getfilename(choices[emoji]));
            },
            child: Container(
              // color: Colors.white,
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: Image.asset(
                choices[emoji],
              ),
              alignment: Alignment.center,
              // height: 80,
              // width: 200,
            ),
          );
        } else {
          // return Container(color: choices[emoji], height: 80, width: 200);
          return Container(
            // height: 80,
            // width: 200,
            padding: const EdgeInsets.all(5),
            // color: Colors.amberAccent,
            decoration: BoxDecoration(
              color: Colors.white38,
              borderRadius: BorderRadius.circular(5),
            ),
            width: gItemWidth / 2,
            height: gItemHeight / 2,
            child:
                //
                InkWell(
              onTap: () {
                _speak(getfilename(choices[emoji]));
              },
              child: Stack(
                children: [
                  Positioned(
                    top: 1,
                    left: 1,
                    child: ClipRect(
                      child: Opacity(
                        opacity: 0.5,
                        child: Image.asset(
                          choices[emoji],
                          width: gItemWidth / 2,
                          height: gItemHeight / 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
      onWillAccept: (data) => data == emoji,
      onAccept: (data) {
        print("====+++======================");
        print(data);
        print(choicesDragShow);
        print("====+++======================");
        setState(() {
          _speak(getfilename(choices[emoji]));

          score[emoji] = true;
          // removeImage();

          if (score.length == 12) {
            plyr.play('audio/final.mp3');
            start = true;
            _controller.play();

            Timer(Duration(seconds: 3), () => newGame());

            // newGame();

          } else
            plyr.play('audio/fit.mp3');
        });
      },
      onLeave: (data) {},
    );
  }

  String getfilename(String file) {
    String basename = file.split('/').last.split('.').first;
    return basename;
  }

  void newGame() {
    start = false;

    plyr.play("audio/start.mp3");
    _animals.shuffle();

    choices.clear();
    for (var i = 0; i < 12; i++) {
      choices[_animals[i].image] = _animals[i].image;
    }
    _getoptionList();
    _dragableList();
    score.clear();

    setState(() {
      gamesPlayed++;
      if (gamesPlayed % 3 == 0) {
        widget.incriment(true);
      }
    });
  }
}
