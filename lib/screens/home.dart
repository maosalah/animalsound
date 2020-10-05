import 'package:animals_sounds/adManager.dart';
import 'package:animals_sounds/screens/draggame.dart';
import 'package:animals_sounds/screens/index.dart';
import 'package:animals_sounds/screens/name.dart';
import 'package:animals_sounds/screens/puzzle.dart';
import 'package:animals_sounds/screens/puzzleLevel.dart';
import 'package:animals_sounds/screens/quiz.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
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
  AudioCache audioCache = AudioCache();
  AudioPlayer player = AudioPlayer();

  void _playFile() async {
    player =
        await audioCache.play('audio/background.mp3'); // assign player here
  }

  void _stopFile() {
    player?.stop(); // stop the file like this
  }

  BannerAd _bannerAd;

  BannerAd createBannerAd() {
    return BannerAd(
      adUnitId: BannerAd.testAdUnitId,
      size: AdSize.banner,
      targetingInfo: targetingInfo,
      listener: (MobileAdEvent event) {
        print("BannerAd event $event");
      },
    );
  }

  @override
  void initState() {
    FirebaseAdMob.instance.initialize(appId: AdManager.appId);
    Wakelock.enable();

    _bannerAd = createBannerAd()
      ..load()
      ..show();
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
      onWillPop: onWillPop,// () async => Navigator.of(context).userGestureInProgress,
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
                          Icons.volume_mute,
                          color: Colors.white,
                        ),
                        size: 30,
                        color: Colors.blueGrey,
                        onPressed: () {
                          _playFile();
                        },
                      ),
                      FancyButton(
                        child: Icon(
                          Icons.settings,
                          color: Colors.white,
                        ),
                        size: 30,
                        color: Colors.blueGrey,
                        onPressed: () {
                   
                        },
                      ),
                      FancyButton(
                        child: Icon(
                          Icons.volume_off,
                          color: Colors.white,
                        ),
                        size: 30,
                        color: Colors.blueGrey,
                        onPressed: () {
                          _stopFile();
                        },
                      ),
                    ],
                  ),
                  ShadowText("Animals",
                      style: TextStyle(
                          fontFamily: "CrushShine",
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.lightGreen)),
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
                            MaterialPageRoute(builder: (context) => Index()),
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
                                builder: (context) => PuzzleLevel()),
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
                            MaterialPageRoute(builder: (context) => QuizPage()),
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
                            MaterialPageRoute(builder: (context) => ColorGame()),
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
