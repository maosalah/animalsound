import 'dart:io';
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

import 'package:in_app_review/in_app_review.dart';
import 'package:animated_background/animated_background.dart';

const String testDevice = "Mobile_id";

class HomeScreen extends StatefulWidget {
  HomeScreen({Key key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final InAppReview _inAppReview = InAppReview.instance;
  String _appStoreId = '7994403312995151606';
  // String _microsoftStoreId = '';
  bool _isAvailable;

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
    // player.setVolume(0.05);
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
    FirebaseAdMob.instance
        .initialize(appId: "ca-app-pub-5934713698863992~6512096595");
    Wakelock.enable();

    _bannerAd = createBannerAd()
      ..load()
      ..show();

    BGM.player = player;
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _inAppReview
          .isAvailable()
          .then(
            (bool isAvailable) => setState(
              () => _isAvailable = isAvailable && !Platform.isAndroid,
            ),
          )
          .catchError((_) => setState(() => _isAvailable = false));
    });
  }

  void _setAppStoreId(String id) => _appStoreId = id;
  // void _setMicrosoftStoreId(String id) => _microsoftStoreId = id;
  Future<void> _requestReview() => _inAppReview.requestReview();

  Future<void> _openStoreListing() => _inAppReview.openStoreListing(
        appStoreId: _appStoreId,
        // microsoftStoreId: _microsoftStoreId,
      );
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

  ParticleOptions particleOptions = ParticleOptions(
    // image: Image.asset('assets/6605464.png'),
    baseColor: Colors.white,
    spawnOpacity: 0.0,
    opacityChangeRate: 0.25,
    minOpacity: 0.1,
    maxOpacity: 0.4,
    spawnMinSpeed: 30.0,
    spawnMaxSpeed: 70.0,
    spawnMinRadius: 7.0,
    spawnMaxRadius: 15.0,
    particleCount: 40,
  );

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
            child: AnimatedBackground(
                behaviour: RandomParticleBehaviour(
                  options: particleOptions,
                ),
                vsync: this,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // _inAppReview.requestReview();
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
                        FancyButton(
                          child: Icon(
                            Icons.rate_review,
                            color: Colors.white,
                          ),
                          size: 30,
                          color: Colors.orange[800],
                          onPressed: () {
                            _inAppReview.requestReview();
                          },
                        ),
                        FancyButton(
                          child: Icon(
                            Icons.settings,
                            color: Colors.white,
                          ),
                          size: 30,
                          color: Colors.lime[700],
                          onPressed: () {
                            // _stopFile();
                          },
                        ),
                      ],
                    ),
                    Column(
                      children: [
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
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FancyButton(
                              child: Text("Animals",
                                  style: TextStyle(
                                      // fontFamily: "Chlorinh",
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white)),
                              size: 70,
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
                            SizedBox(
                              width: 20,
                            ),
                            FancyButton(
                              child: Text("Puzzle",
                                  style: TextStyle(
                                      // fontFamily: "Chlorinh",
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white)),
                              size: 70,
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
                          ],
                        ),
                        SizedBox(
                          height: 40,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              highlightColor: Colors.purple,
                              onTap: () {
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
                              child: Column(
                                children: [
                                  Transform(
                                    // Transform widget
                                    transform: Matrix4.identity()
                                      ..setEntry(3, 2, 0.001) // perspective
                                      ..rotateX(-0.1) // changed
                                      ..rotateY(-0.4), // changed
                                    alignment: FractionalOffset.center,
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        // color: Colors.purple[300],
                                        gradient: LinearGradient(
                                            begin: Alignment.topRight,
                                            end: Alignment.bottomCenter,
                                            stops: [
                                              0.1,
                                              0.9
                                            ],
                                            colors: [
                                              Colors.orange,
                                              Colors.orange[300],
                                            ]),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 6.0,
                                        ),
                                      ),
                                      child: Image.asset(
                                        "assets/btnmatching.png",
                                        width: 120,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    width: 150,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Center(child: Text(" Quiz ")),
                                  ),
                                ],
                              ),
                            ),
                            // FancyButton(
                            //   child: Text("Quiz",
                            //       style: TextStyle(
                            //           // fontFamily: "Chlorinh",
                            //           fontSize: 25,
                            //           fontWeight: FontWeight.bold,
                            //           color: Colors.white)),
                            //   size: 70,
                            //   color: Colors.orange,
                            //   onPressed: () {
                            //     Navigator.push(
                            //       context,
                            //       MaterialPageRoute(
                            //           builder: (context) => QuizPage(
                            //                 mainAudioCache: audioCache,
                            //                 mainPlayer: player,
                            //                 startPlayer: _playFile,
                            //                 stopPlayer: _stopFile,
                            //               )),
                            //     );
                            //   },
                            // ),
                            SizedBox(
                              width: 20,
                            ),
                            InkWell(
                              highlightColor: Colors.purple,
                              onTap: () {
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
                              child: Column(
                                children: [
                                  Transform(
                                    // Transform widget
                                    transform: Matrix4.identity()
                                      ..setEntry(3, 2, 0.001) // perspective
                                      ..rotateX(-0.2) // changed
                                      ..rotateY(0.2), // changed
                                    alignment: FractionalOffset.center,
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        // color: Colors.purple[300],
                                        gradient: LinearGradient(
                                            begin: Alignment.topRight,
                                            end: Alignment.bottomCenter,
                                            stops: [
                                              0.1,
                                              0.9
                                            ],
                                            colors: [
                                              Colors.purple,
                                              Colors.purple[300],
                                            ]),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 6.0,
                                        ),
                                      ),
                                      child: Image.asset(
                                        "assets/btnmatching.png",
                                        width: 120,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    width: 150,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Center(child: Text(" Matching ")),
                                  ),
                                  // FancyButton(
                                  //   child: Text("Matching",
                                  //       style: TextStyle(
                                  //           // fontFamily: "Chlorinh",
                                  //           fontSize: 25,
                                  //           fontWeight: FontWeight.bold,
                                  //           color: Colors.white)),
                                  //   size: 70,
                                  //   color: Colors.purple,
                                  //   onPressed: () {
                                  //     Navigator.push(
                                  //       context,
                                  //       MaterialPageRoute(
                                  //           builder: (context) => ColorGame(
                                  //                 mainAudioCache: audioCache,
                                  //                 mainPlayer: player,
                                  //                 startPlayer: _playFile,
                                  //                 stopPlayer: _stopFile,
                                  //               )),
                                  //     );
                                  //   },
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                )),
          ),
        ),
      ),
    );
  }
}
