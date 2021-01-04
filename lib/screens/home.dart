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
import 'package:cool_alert/cool_alert.dart';
import 'package:share_plus/share_plus.dart';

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
  BannerAd _bannerAd;
  InterstitialAd interstitialAd;
  int backToHomePage = 0;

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
    player.setVolume(0.50);
  }

  void _stopFile() {
    player?.stop(); // stop the file like this
  }

  void _incriment(bool show) {
    if (!show) {
      backToHomePage++;
        print("=========+++++++=_______");
        print(backToHomePage);
      if (backToHomePage == 5) {
        _reviewUs();
        // backToHomePage = 0;
        print("=========+++++++=_______");
        print(backToHomePage);
      }
      if (backToHomePage % 10 == 0) {
        if (interstitialAd != null) interstitialAd.dispose();
        interstitialAd = createInterstitialAd()
          ..load()
          ..show();
      }
    } else {
      _bannerAd = createBannerAd()
        ..load()
        ..show(anchorType: AnchorType.bottom);

      if (interstitialAd != null) interstitialAd.dispose();
      interstitialAd = createInterstitialAd()
        ..load()
        ..show();
    }
  }

  Future<void> _reviewUs() async {
    if (await _inAppReview.isAvailable()) {
      CoolAlert.show(
          context: context,
          type: CoolAlertType.confirm,
          text: "If you love our app, please take a moment to rate it.",
          confirmBtnText: "Rate",
          cancelBtnText: "Cancel",
          confirmBtnColor: Colors.green,
          // onCancelBtnTap: () {
          //   //
          // },
          onConfirmBtnTap: () {
            _inAppReview.requestReview();
            Navigator.pop(context);
          });
    }
  }

  BannerAd createBannerAd() {
    return BannerAd(
      // adUnitId: InterstitialAd.testAdUnitId,
      adUnitId: "ca-app-pub-5934713698863992/5199014923",
      size: AdSize.banner,
      targetingInfo: targetingInfo,
      listener: (MobileAdEvent event) {
        print("BannerAd event $event");
      },
    );
  }

  InterstitialAd createInterstitialAd() {
    return InterstitialAd(
        // adUnitId: InterstitialAd.testAdUnitId,
      adUnitId: "ca-app-pub-5934713698863992/7337019645",

        //Change Interstitial AdUnitId with Admob ID
        targetingInfo: targetingInfo,
        listener: (MobileAdEvent event) {
          print("IntersttialAd $event");
        });
  }

  @override
  void initState() {
    FirebaseAdMob.instance
        .initialize(appId: "ca-app-pub-5934713698863992~6512096595");
        // .initialize(appId: BannerAd.testAdUnitId);

    Wakelock.enable();

    _bannerAd = createBannerAd()
      ..load()
      ..show();

    // interstitialAd = createInterstitialAd()..load()..show();

    BGM.player = player;
    super.initState();
    _playFile();
    WidgetsBinding.instance.addPostFrameCallback((_) {});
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
    interstitialAd?.dispose();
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
                    Column(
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
                            // FancyButton(
                            //   child: Icon(
                            //     Icons.rate_review,
                            //     color: Colors.white,
                            //   ),
                            //   size: 30,
                            //   color: Colors.orange[800],
                            //   onPressed: () {
                            //     CoolAlert.show(
                            //         context: context,
                            //         type: CoolAlertType.confirm,
                            //         text: "If you love our app, please take a moment to rate it.",
                            //         confirmBtnText: "Rate",
                            //         cancelBtnText: "Cancel",
                            //         confirmBtnColor: Colors.green,
                            //         onCancelBtnTap: (){
                            //           //
                            //         },
                            //         onConfirmBtnTap: () {
                            //           _inAppReview.requestReview();
                            //         }
                            //         );

                            //   },
                            // ),
                            FancyButton(
                              child: Icon(
                                Icons.share,
                                color: Colors.white,
                              ),
                              size: 30,
                              color: Colors.lime[700],
                              onPressed: () {
                                // _stopFile();
                                Share.share(
                                    'Please check out the "Animal Sounds" App https://bit.ly/3rDKjk4');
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
                            InkWell(
                              highlightColor: Colors.purple,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Index(
                                            mainAudioCache: audioCache,
                                            mainPlayer: player,
                                            startPlayer: _playFile,
                                            stopPlayer: _stopFile,
                                            incriment: _incriment,
                                          )),
                                );
                              },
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
                                        Colors.green[600],
                                        Colors.green[400],
                                      ]),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.green[600],
                                    width: 6.0,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      " Animals ",
                                      style: TextStyle(
                                          color: Colors.red[50],
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Image.asset(
                                      "assets/btnanimals.png",
                                      width: 90,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            InkWell(
                              highlightColor: Colors.purple,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => PuzzleLevel(
                                            mainAudioCache: audioCache,
                                            mainPlayer: player,
                                            startPlayer: _playFile,
                                            stopPlayer: _stopFile,
                                            incriment: _incriment,
                                          )),
                                );
                              },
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
                                        Colors.pink,
                                        Colors.pink[400],
                                      ]),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.pink[400],
                                    width: 6.0,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      " Puzzle ",
                                      style: TextStyle(
                                          color: Colors.red[50],
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Image.asset(
                                      "assets/btnpuzzle.png",
                                      width: 90,
                                    ),
                                  ],
                                ),
                              ),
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
                                            incriment: _incriment,
                                          )),
                                );
                              },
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
                                        Colors.redAccent[400],
                                        Colors.redAccent,
                                      ]),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.redAccent[400],
                                    width: 6.0,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      " Quiz ",
                                      style: TextStyle(
                                          color: Colors.red[50],
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Image.asset(
                                      "assets/btnquiz.png",
                                      width: 90,
                                    ),
                                  ],
                                ),
                              ),
                            ),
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
                                            incriment: _incriment,
                                          )),
                                );
                              },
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
                                        Colors.purple[400],
                                      ]),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.purple,
                                    width: 6.0,
                                  ),
                                ),
                                child: Column(children: [
                                  Text(
                                    " Matching ",
                                    style: TextStyle(
                                        color: Colors.purple[50],
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Image.asset(
                                    "assets/btnmatching.png",
                                    width: 90,
                                  ),
                                ]),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(height: 1, child: Text(""))
                  ],
                )),
          ),
        ),
      ),
    );
  }
}
