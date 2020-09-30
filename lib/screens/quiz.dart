import 'dart:async';
import 'dart:math';

import 'package:animals_sounds/commun.dart';
import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/AnimalNameList.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flare_flutter/flare_controller.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter_tts/flutter_tts.dart';

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final FlareControls controls = FlareControls();
  FlareCompletedCallback callback;

  AudioCache audioCache = AudioCache();
  AudioPlayer player = AudioPlayer();
  List<Animal> _animals = List<Animal>();
  List<Animal> _selectedAnimals = List<Animal>();
  Animal selectedAnimal = new Animal();
  List<Color> color = [];
  bool start = false;
  bool clickbale = true;
  FlutterTts flutterTts = FlutterTts();
  dynamic languages;
  dynamic voices;
  String language;
  double volume = 1;
  double pitch = 1.0;
  double rate = 1;
  TtsState ttsState = TtsState.stopped;

  final Commun commun = new Commun();
  final _random = new Random();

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

  Future _stop() async {
    var result = await flutterTts.stop();
    if (result == 1) setState(() => ttsState = TtsState.stopped);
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

  void _playSuccessAnimation() {
    // Use the controls to trigger an animation.
    controls.play("success");
  }

  Future<void> restart() async {
    setState(() {
      selectedAnimal = _animals[_random.nextInt(_animals.length)];
      _selectedAnimals.clear();

      _selectedAnimals.add(selectedAnimal);
      _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
      _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
      _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
      commun.shuffle(_selectedAnimals);
      color.clear();
      color.add(Colors.white38);
      color.add(Colors.white38);
      color.add(Colors.white38);
      color.add(Colors.white38);
      start = false;
      clickbale = true;
    });
    if (player != null) player.stop();
    player = await audioCache.play(selectedAnimal.sound);
  }

  // bool start = true;
  @override
  void initState() {
    initTts();
    commun.getAllAnimals(context).then((animals) {
      setState(() {
        _animals = animals;
        selectedAnimal = _animals[_random.nextInt(_animals.length)];

        _selectedAnimals.add(selectedAnimal);
        _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
        _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
        _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
        commun.shuffle(_selectedAnimals);
      });
    });
//     setState(()  {

//        if (player != null) player.stop();
//        if(selectedAnimal !=null)
//                            audioCache.play(selectedAnimal.sound).then((_p){
// player = _p;
//                           });
//    });
    color.add(Colors.white38);
    color.add(Colors.white38);
    color.add(Colors.white38);
    color.add(Colors.white38);

    super.initState();
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  List<Widget> quizOption(List<Animal> _selectedAnimals) {
    List<Widget> options = [];
    // for (var item in _selectedAnimals) {
    for (var i = 0; i < _selectedAnimals.length; i++) {
      options.add(
        Bounce(
          duration: Duration(milliseconds: 300),
          onPressed: () {
              if (player != null) player.stop();

            setState(()  {
              if (clickbale) {
                clickbale = false;
                if (_selectedAnimals[i].name == selectedAnimal.name) {
              
                  color[i] = Colors.green;
                  start = true;
                
                  switch (_random.nextInt(3)) {
                    case 0:
                       audioCache.play("audio/4331.mp3");
                      break;
                    case 1:
                   audioCache.play("audio/4457.mp3");
                      break;
                    case 2:
                       audioCache.play("audio/success.mp3");
                      break;
                    case 3:
                     audioCache.play("audio/2989.mp3");
                      break;
                    default:
                     audioCache.play("audio/success.mp3");
                  }
    _playSuccessAnimation();
                  Timer(Duration(seconds: 3), () => restart());
                } else {
                  color[i] = Colors.red;
                  audioCache.play("audio/error.mp3");
                  Timer(Duration(seconds: 2), () => restart());
                }
              }
            });
          },
          child: Container(
              padding: const EdgeInsets.all(20),

              // color: Colors.amberAccent,
              decoration: BoxDecoration(
                color: color[i], //Colors.white38,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.black, width: 5),
              ),
              child: Image.asset(_selectedAnimals[i].image)),
        ),
      );
    }
    return options;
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
            image: AssetImage("assets/2697.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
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
                      },
                    ),
                    Center(
                        child: ShadowText("Quiz",
                            style: TextStyle(
                                fontFamily: "Chlorinh",
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Colors.black))),
                    FancyButton(
                      child: Icon(
                        Icons.volume_off,
                        color: Colors.white,
                      ),
                      size: 30,
                      color: Colors.blueGrey,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 100,
              left: 0,
              width: MediaQuery.of(context).size.width,
              // height: MediaQuery.of(context).size.height - 100,
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Center(
                        child: ShadowText(
                            selectedAnimal.name != null
                                ? selectedAnimal.name
                                : "",
                            style: TextStyle(
                                fontFamily: "CrushShine",
                                fontSize: 50,
                                // fontWeight: FontWeight.bold,
                                color: Colors.green))),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        FancyButton(
                          child: Icon(
                            Icons.child_care,
                            color: Colors.white,
                          ),
                          size: 30,
                          color: Colors.red,
                          onPressed: () {
                            _speak(selectedAnimal.name);
                          },
                        ),
                        FancyButton(
                          child: Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 40,
                          ),
                          size: 60,
                          color: Colors.pinkAccent,
                          onPressed: () async {
                            if (player != null) player.stop();
                            player =
                                await audioCache.play(selectedAnimal.sound);
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            Positioned(
              top: 270,
              left: 0,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height - 300,
              child: Container(
                padding: const EdgeInsets.all(20),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20.0,
                  mainAxisSpacing: 20.0,
                  children: quizOption(_selectedAnimals),
                ),
              ),
            ),
            if (start)
              Positioned(
                top: 250,
                left: 0,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height - 300,
                child: FlareActor(
                  "assets/flr/explode.flr",
                  alignment: Alignment.center,
                  fit: BoxFit.contain,
                  animation: "explode",
                  controller: controls,
                  callback: callback,
                ),
              )
          ],
        ),
      ),
    );
  }
}
