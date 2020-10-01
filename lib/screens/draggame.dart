import 'dart:math';

import 'package:animals_sounds/commun.dart';
import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:flutter/material.dart';

AudioCache plyr = AudioCache();

class ColorGame extends StatefulWidget {
  ColorGame({Key key}) : super(key: key);

  createState() => ColorGameState();
}

class ColorGameState extends State<ColorGame> {
  /// Map to keep track of score
  final Map<String, bool> score = {};
  List<Animal> _animals = List<Animal>();

  /// Choices for game
  final Map choices = {};
  List<Widget> choicesDrag = [];
  List<Widget> choicesOptions = [];

  @override
  void initState() {
    final Commun commun = new Commun();
    commun.getAllAnimals(context).then((animals) {
      setState(() {
        _animals = animals;
        _animals.shuffle();

        for (var i = 0; i < 4; i++) {
          choices[_animals[i].image] = _animals[i].image;
        }
      });
      _getoptionList();
      _dragableList();
      // score.clear();
    });

    super.initState();
  }

  // Random seed to shuffle order of items.
  int seed = 0;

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
          child:
             
              Column(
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
                          Navigator.pop(context);
                        },
                      ),
                      Center(
                          child: ShadowText("Drag Game",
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
              Expanded(
                // padding: const EdgeInsets.all(20),
                child: Container(
                       padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Flexible(
                     
                       fit: FlexFit.tight,
                        
                        // flex: Flex,
                        child:Container(
                        height: 500,
                        child:
                         GridView.count(
                           childAspectRatio: 1.2,
                          crossAxisCount: 2,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          children: choicesOptions
                        ),
                        ),
                      ),
                      Flexible(
                        
                      //  fit: FlexFit.tight,
                        child: Stack(
                            children: choicesDrag),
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
    );
  }

  void removeImage() {
    setState(() {
      choicesDrag.removeLast();
    });
  }


  List<Widget> _getoptionList(){
  setState(() {
      choicesOptions.clear();
     choicesOptions=  choices.keys
                              .map((emoji) => _buildDragTarget(emoji))
                              .toList()
                                ..shuffle(Random(seed));
                          });
  }

  List<Widget> _dragableList() {
    setState(() {
      choicesDrag.clear();
      choicesDrag = choices.keys.map((emoji) {
        return Positioned(
          top: 50,
          left: 100,
          child: Container(
            padding: const EdgeInsets.all(5),
            height: 150,
            width: 150,
              decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
             border: Border.all(color: Colors.brown, width: 5),
            ),
            child: Draggable<String>(
              data: emoji,
              child: Image.asset(
                choices[emoji],
                height: 150,
                width: 150,
              ),
              feedback: Image.asset(
                choices[emoji],
                height: 50,
                width: 100,
              ),
              childWhenDragging: Image.asset(
                choices[emoji],
                height: 50,
                width: 100,
              ),
            ),
          ),
        );
      }).toList();
    });
  }

  Widget _buildDragTarget(emoji) {
    return DragTarget<String>(
      builder: (BuildContext context, List<String> incoming, List rejected) {
        if (score[emoji] == true) {
          return Container(
            // color: Colors.white,
               decoration: BoxDecoration(
              color: Colors.white38,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Image.asset(
              choices[emoji],
            ),
            alignment: Alignment.center,
            height: 80,
            width: 200,
          );
        } else {
          // return Container(color: choices[emoji], height: 80, width: 200);
          return Container(
            height: 80,
            width: 200,
            child: Image.asset(
              choices[emoji],
              height: 50,
              width: 100,
              color: Colors.brown,
            ),
          );
        }
      },
      onWillAccept: (data) => data == emoji,
      onAccept: (data) {
        setState(() {
          score[emoji] = true;
          removeImage();

          if(score.length == 4)
          {
            newGame();
          }
          // plyr.play('success.mp3');
        });
      },
      onLeave: (data) {},
    );
  }

void newGame(){
               _animals.shuffle();

                choices.clear();
                for (var i = 0; i < 4; i++) {
                  choices[_animals[i].image] = _animals[i].image;
                }
                  _getoptionList();
                  _dragableList();
                  score.clear();
}
}
