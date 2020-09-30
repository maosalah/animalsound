import 'dart:async';
import "dart:math";

import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/PuzzlePiece.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:explosion_animation/explosion_animation.dart';
import 'package:animals_sounds/screens/widget/AnimatedBalloon.dart';

int counter = 0;

class PuzzlePage extends StatefulWidget {

  final  rows;
  final  cols;
  String number;
  PuzzlePage({Key key, this.rows, this.cols}) : super(key: key);

  @override
  _PuzzlePageState createState() => _PuzzlePageState();
}

var key = Explode.getKey();

class _PuzzlePageState extends State<PuzzlePage> {
  List<Widget> ballonAnimations = [];

  List<Animal> _animals = List<Animal>();
  Image _image;
  AudioCache audioCache = AudioCache();
  AudioPlayer player = AudioPlayer();
  List<Widget> pieces = [];

  Future getImage() {

      audioCache.play("audio/finish.mp3");
    final _random = new Random();
    _image = Image.asset(
        "assets/puzzle/i" + _random.nextInt(27).toString() + ".jpg");

    splitImage(_image);
  }

  Widget getballons() {
    final _random = new Random();

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    setState(() {
      ballonAnimations.clear();
    });
    for (var i = 0; i < 20; i++) {
      final left = _random.nextDouble() * width;
      final top = _random.nextDouble() * height * 2;

      setState(() {
        ballonAnimations.add(AnimatedBalloon(
          key: GlobalKey(),
          top: top,
          left: left,
          removeBalloon: this.removeBalloon,
        ));
      });
    }
  }

  void removeBalloon(Widget widget) {
    setState(() {
      ballonAnimations.remove(widget);
      // ballonAnimations.add(widget);
    });
  }

  // we need to find out the image size, to be used in the PuzzlePiece widget
  Future<Size> getImageSize(Image image) async {
    final Completer<Size> completer = Completer<Size>();
    Size size;
    image.image
        .resolve(new ImageConfiguration())
        .addListener(ImageStreamListener((ImageInfo info, bool _) {
      size = Size(info.image.width.toDouble(), info.image.height.toDouble());

      completer.complete(size);
    }));

    return await completer.future;
  }

  // here we will split the image into small pieces using the rows and columns defined above; each piece will be added to a stack
  void splitImage(Image image) async {
    getImageSize(image).then((imageSize) {
      final imageHeight = MediaQuery.of(context).size.height *
          MediaQuery.of(context).size.width /
          imageSize.width;

      pieces = [];
      setState(() {
        counter = 0;
      });
      pieces.add(Positioned(
          top: 0,
          left: 0,
          child: Container(
            margin: const EdgeInsets.all(10.0),
            // padding: const EdgeInsets.all(40.0),
            decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 5)),
            // color: Colors.grey,
            width: MediaQuery.of(context).size.width - 20,
            //  height:   277.44 - (92.48/3),
            height:
                imageHeight - (imageHeight / ((9))) - 15,
            child: Opacity(opacity: 0.2, child: _image),
          )));
      for (int x = 0; x < widget.rows; x++) {
        for (int y = 0; y < widget.cols; y++) {
          setState(() {
            pieces.add(PuzzlePiece(
                key: GlobalKey(),
                image: image,
                imageSize: imageSize,
                row: x,
                col: y,
                maxRow: widget.rows,
                maxCol: widget.cols,
                incement: this.incement,
                bringToTop: this.bringToTop,
                sendToBack: this.sendToBack));
          });
        }
      }
    });
  }

  // when the pan of a piece starts, we need to bring it to the front of the stack
  void incement(Widget widgets) {
    setState(() {
      counter++;
      // print("zzzzzz");
      print(counter);
      if (counter == (widget.rows * widget.cols)) {
        audioCache.play("audio/finish.mp3");
        getballons();
        Timer(Duration(seconds: 15), () => getImage());

        // getImage()
      }
    });
  }

  // when the pan of a piece starts, we need to bring it to the front of the stack
  void bringToTop(Widget widget) {
    setState(() {
      pieces.remove(widget);
      pieces.add(widget);
    });
  }

  // when a piece reaches its final position, it will be sent to the back of the stack to not get in the way of other, still movable, pieces
  void sendToBack(Widget widget) {
    setState(() {
      pieces.remove(widget);
      pieces.insert(1, widget);
    });
  }

  @override
  void initState() {
    getImage();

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
            height: MediaQuery.of(context).size.height,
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

                Positioned(
                  top: 100,
                  left: 0,
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height - 100,
                  child: SafeArea(
                    child: new Center(
                      child: Container(

                          // color: Colors.grey,

                          child: Stack(children: pieces)),
                    ),
                  ),
                ),
                // ),

                Stack(
                  children: ballonAnimations,
                ),
              ],
            )));
  }
}
