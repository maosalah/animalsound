import 'dart:async';
import 'dart:math';

import 'package:animals_sounds/commun.dart';
import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flare_flutter/flare_controller.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flare_flutter/flare_actor.dart';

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

  final Commun commun = new Commun();
  final _random = new Random();

  void _playSuccessAnimation() {
    // Use the controls to trigger an animation.
    controls.play("success");
  }

  Future<void> restart() async {
    setState(()  {
                                   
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
    commun.getAllAnimals(context).then((animals) {
      setState(() async {
        _animals = animals;
        selectedAnimal = _animals[_random.nextInt(_animals.length)];

        _selectedAnimals.add(selectedAnimal);
        _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
        _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
        _selectedAnimals.add(_animals[_random.nextInt(_animals.length)]);
        commun.shuffle(_selectedAnimals);
        if (player != null) player.stop();
                        player = await audioCache.play(selectedAnimal.sound);
      });
    });
    color.add(Colors.white38);
    color.add(Colors.white38);
    color.add(Colors.white38);
    color.add(Colors.white38);

    super.initState();
  }

  List<Widget> quizOption(List<Animal> _selectedAnimals) {
    List<Widget> options = [];
    // for (var item in _selectedAnimals) {
    for (var i = 0; i < _selectedAnimals.length; i++) {
      options.add(
        Bounce(
          duration: Duration(milliseconds: 300),
          onPressed: () {
            setState(() {
              if (clickbale) {
                clickbale = false;
                if (_selectedAnimals[i].name == selectedAnimal.name) {
                  _playSuccessAnimation();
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
                    // FancyButton(
                    //   child: Icon(
                    //     Icons.play_arrow,
                    //     color: Colors.white,
                    //   ),
                    //   size: 30,
                    //   color: Colors.red,
                    //   onPressed: () {
                    //     Navigator.pop(context);
                    //   },
                    // ),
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
                    FancyButton(
                      child: Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 40,
                      ),
                      size: 30,
                      color: Colors.blueGrey,
                      onPressed: () async {
                        if (player != null) player.stop();
                        player = await audioCache.play(selectedAnimal.sound);
                      },
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 250,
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
