import 'package:animals_sounds/adManager.dart';
import 'package:animals_sounds/globals/bgm.dart';
import 'package:animals_sounds/screens/draggame.dart';
import 'package:animals_sounds/screens/index.dart';

import 'package:animals_sounds/screens/puzzleLevel.dart';
import 'package:animals_sounds/screens/quiz.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import 'package:wakelock/wakelock.dart';

import 'package:firebase_admob/firebase_admob.dart';
import 'package:fluttertoast/fluttertoast.dart';

const String testDevice = "Mobile_id";

class HomeScreen extends StatefulWidget {
  HomeScreen({Key key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const MobileAdTargetingInfo targetingInfo = MobileAdTargetingInfo(
    testDevices: testDevice != null ? <String>[testDevice] : null,
    keywords: <String>['game', 'kids'],
    // contentUrl: 'http://foo.com/bar.html',
    childDirected: true,
    nonPersonalizedAds: true,
  );
  static AudioPlayer player = AudioPlayer();
  AudioCache audioCache = AudioCache(fixedPlayer: player);

  void _playFile() async {
    player =
        await audioCache.loop('audio/background.mp3'); // assign player here
    player.setVolume(0.05);
  }

  void _stopFile() {
    player?.stop(); // stop the file like this
  }

  BannerAd _bannerAd;

  BannerAd createBannerAd() {
    return BannerAd(
      adUnitId: "ca-app-pub-5934713698863992/5199014923",
      size: AdSize.banner,
      targetingInfo: targetingInfo,
      listener: (MobileAdEvent event) {
        print("BannerAd event $event");
      },
    );
  }

  @override
  void initState() {
    FirebaseAdMob.instance.initialize(appId: "ca-app-pub-5934713698863992~6512096595");
    Wakelock.enable();

    _bannerAd = createBannerAd()
      ..load()
      ..show();

      BGM.player = player;
    super.initState();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    _playFile();
    super.dispose();
  }

  DateTime currentBackPressTime;

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(msg: "Swipe again to exit");
      return Future.value(false);
    }
    return Future.value(true);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop:
          onWillPop, // () async => Navigator.of(context).userGestureInProgress,
      child: Scaffold(
        body: Center(
          child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                //  border: Border.all(color: Colors.blueAccent)),
                // border: Border.all(color: Colors.blueAccent)),
                image: DecorationImage(
                  image: AssetImage("assets/2697.jpg"),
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
                          (player.state.toString() ==
                                  "AudioPlayerState.PLAYING")
                              ? Icons.volume_up
                              : Icons.volume_off,
                          color: Colors.white,
                        ),
                        size: 30,
                        color: Colors.blueGrey,
                        onPressed: () {
                          if (player.state.toString() ==
                              "AudioPlayerState.PLAYING")
                            _stopFile();
                          else
                            _playFile();

  setState(() {
                        player.state = player.state;
                      });                            
                        },
                      ),
                      // FancyButton(
                      //   child: Icon(
                      //     Icons.settings,
                      //     color: Colors.white,
                      //   ),
                      //   size: 30,
                      //   color: Colors.blueGrey,
                      //   onPressed: () {

                      //   },
                      // ),
                      // FancyButton(
                      //   child: Icon(
                      //     Icons.volume_off,
                      //     color: Colors.white,
                      //   ),
                      //   size: 30,
                      //   color: Colors.blueGrey,
                      //   onPressed: () {
                      //     _stopFile();
                      //   },
                      // ),
                    ],
                  ),
                  Column(children: [
                  ShadowText(
                    "Animals",
                    style: TextStyle(
                        fontFamily: "CrushShine",
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        color: Colors.lightGreen),
                  ),
                  ShadowText(
                    "Sound",
                    style: TextStyle(
                        fontFamily: "CrushShine",
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink),
                  ),
                  ],),
                  //           ShadowText(
                  //   "Sounds",
                  //   style: TextStyle(
                  //       fontFamily: "CrushShine",
                  //       fontSize: 60,
                  //       fontWeight: FontWeight.bold,
                  //       color: Colors.lightGreen),
                  // ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FancyButton(
                        child: Text("Animal Sounds",
                            style: TextStyle(
                                fontFamily: "Chlorinh",
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        size: 80,
                        color: Colors.red,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Index(
                                      mainAudioCache: audioCache,
                                      mainPlayer: player,
                                      startPlayer: _playFile,
                                      stopPlayer: _stopFile,
                                    )),
                          );
                        },
                      ),
                      // SizedBox(
                      //   height: 40,
                      // ),
                      // FancyButton(
                      //   child: Text("Animal Names",
                      //       style: TextStyle(
                      //           fontFamily: "Chlorinh",
                      //           fontSize: 25,
                      //           fontWeight: FontWeight.bold,
                      //           color: Colors.white)),
                      //   size: 80,
                      //   color: Colors.green,
                      //   onPressed: () {
                      //     Navigator.push(
                      //       context,
                      //       MaterialPageRoute(
                      //           builder: (context) => NameScreen()),
                      //     );
                      //   },
                      // ),
                      SizedBox(
                        height: 40,
                      ),
                      FancyButton(
                        child: Text("Puzzle Game",
                            style: TextStyle(
                                fontFamily: "Chlorinh",
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        size: 85,
                        color: Colors.lightBlue,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PuzzleLevel(
                                      mainAudioCache: audioCache,
                                      mainPlayer: player,
                                      startPlayer: _playFile,
                                      stopPlayer: _stopFile,
                                    )),
                          );

                          // Navigator.of(context).pop();
                        },
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      FancyButton(
                        child: Text("Quiz Game",
                            style: TextStyle(
                                fontFamily: "Chlorinh",
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        size: 85,
                        color: Colors.orange,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => QuizPage(
                                      mainAudioCache: audioCache,
                                      mainPlayer: player,
                                      startPlayer: _playFile,
                                      stopPlayer: _stopFile,
                                    )),
                          );
                        },
                      ),

                      SizedBox(
                        height: 40,
                      ),
                      FancyButton(
                        child: Text("Drag Game",
                            style: TextStyle(
                                fontFamily: "Chlorinh",
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        size: 85,
                        color: Colors.purple,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ColorGame(
                                      mainAudioCache: audioCache,
                                      mainPlayer: player,
                                      startPlayer: _playFile,
                                      stopPlayer: _stopFile,
                                    )),
                          );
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
