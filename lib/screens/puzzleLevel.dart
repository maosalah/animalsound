import 'package:animals_sounds/screens/puzzle.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class PuzzleLevel extends StatefulWidget {
  PuzzleLevel(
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
  Function startPlayer;
  Function incriment;
  @override
  _PuzzleLevelState createState() => _PuzzleLevelState();
}

class _PuzzleLevelState extends State<PuzzleLevel> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Scaffold(
        body: Center(
          child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                //  border: Border.all(color: Colors.blueAccent)),
                // border: Border.all(color: Colors.blueAccent)),
                image: DecorationImage(
                  image: AssetImage("assets/gDEQmM.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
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
                          child: ShadowText("Puzzle",
                              style: TextStyle(
                                  fontFamily: "CrushShine",
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black)

                              //  GoogleFonts.butterflyKids(
                              //   textStyle: TextStyle(
                              //       fontSize: 30,
                              //       fontWeight: FontWeight.bold,
                              //       letterSpacing: .5),
                              // ),
                              )),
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
                  ShadowText("Level",
                      style: TextStyle(
                          fontFamily: "CrushShine",
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.lightBlue)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FancyButton(
                        child: Text("Easy 2X2",
                            style: TextStyle(
                                fontFamily: "",
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        size: 80,
                        color: Colors.red,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PuzzlePage(
                                      cols: 2,
                                      rows: 2,
                                      mainAudioCache: widget.mainAudioCache,
                                      mainPlayer: widget.mainPlayer,
                                      startPlayer: widget.startPlayer,
                                      stopPlayer: widget.stopPlayer,
                                       incriment: widget.incriment
                                    )),
                          );
                        },
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      FancyButton(
                        child: Text("Normal 2X3",
                            style: TextStyle(
                                fontFamily: "",
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        size: 80,
                        color: Colors.green,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PuzzlePage(
                                      cols: 2,
                                      rows: 3,
                                      mainAudioCache: widget.mainAudioCache,
                                      mainPlayer: widget.mainPlayer,
                                      startPlayer: widget.startPlayer,
                                      stopPlayer: widget.stopPlayer,
                                    )),
                          );
                        },
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      FancyButton(
                        child: Text("Hard 3X3",
                            style: TextStyle(
                                fontFamily: "",
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        size: 85,
                        color: Colors.lightBlue,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PuzzlePage(
                                      cols: 3,
                                      rows: 3,
                                      mainAudioCache: widget.mainAudioCache,
                                      mainPlayer: widget.mainPlayer,
                                      startPlayer: widget.startPlayer,
                                      stopPlayer: widget.stopPlayer,
                                    )),
                          );
                        },
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      FancyButton(
                        child: Text("Very Hard 4X4",
                            style: TextStyle(
                                fontFamily: "",
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        size: 85,
                        color: Colors.orange,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PuzzlePage(
                                      cols: 4,
                                      rows: 4,
                                      mainAudioCache: widget.mainAudioCache,
                                      mainPlayer: widget.mainPlayer,
                                      startPlayer: widget.startPlayer,
                                      stopPlayer: widget.stopPlayer,
                                    )),
                          );

                          // Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                ],
              )),
        ),
      ),
    );
  }
}
