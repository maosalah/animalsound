import 'dart:async';
import "dart:math";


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
  final rows;
  final cols;
  String number;

  final AudioPlayer mainPlayer;
  final AudioCache mainAudioCache;
  Function stopPlayer;
  Function startPlayer;
  Function incriment;

  PuzzlePage(
      {Key key,
      this.rows,
      this.cols,
      this.mainAudioCache,
      this.mainPlayer,
      this.startPlayer,
      this.stopPlayer,
      this.incriment
      })
      : super(key: key);

  @override
  _PuzzlePageState createState() => _PuzzlePageState();
}

var key = Explode.getKey();

class _PuzzlePageState extends State<PuzzlePage> {
  List<Widget> ballonAnimations = [];
  int gamesPlayed = 0;
  Image _image;
  AudioCache audioCache = AudioCache();
  AudioPlayer player = AudioPlayer(mode: PlayerMode.LOW_LATENCY);
  List<Widget> pieces = [];

 getImage() {
    audioCache.play("audio/start.mp3");
    final _random = new Random();
    _image = Image.asset(
        "assets/puzzle/i" + _random.nextInt(27).toString() + ".jpg");

    splitImage(_image);

    setState(() {
      gamesPlayed++;
      if(gamesPlayed % 5 == 0){
        print("------------------00------");
        print(gamesPlayed);
        print("-------------------00-----");
        widget.incriment(true);
    }
    });
   


    

  }

 getballons() {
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

     final widg = MediaQuery.of(context).size.width ;

      pieces = [];
      setState(() {
        counter = 0;
      });

      pieces.add(
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            color: Colors.white,
             margin: const EdgeInsets.all(15.0),
            // margin: const EdgeInsets.all(10.0),
            // padding: const EdgeInsets.all(40.0),
            // decoration: BoxDecoration(
            //     border: Border.all(color: Colors.red, width: 5)),
            // color: Colors.grey,
            // width: MediaQuery.of(context).size.width - 20,
            // //  height:   277.44 - (92.48/3),
            // height: imageHeight - (imageHeight / ((9))) - 15,

            width: widg-30,
            // height: (MediaQuery.of(context).size.height) *
            //     MediaQuery.of(context).size.width /
            //     imageSize.width,

            child:
                // Opacity(opacity: 0.4, child: _image),

                CustomPaint(
              painter: ShapesPainter(
                maxRow: widget.rows,
                maxCol: widget.cols,
                // progress:   _controller.value,
              ),
              child: Opacity(opacity: 0.4, child: _image),
            ),
          ),
        ),
      );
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
        audioCache.play("audio/finalPuzzle.mp3");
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
    // player.dispose();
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
                image: AssetImage("assets/puzzlebg.jpg"),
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
                            widget.mainPlayer.state = widget.mainPlayer.state;
                          });
                        },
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

Path getPiecePath(Size size, int row, int col, int maxRow, int maxCol) {
  final width = size.width / maxCol;
  final height = size.height / maxRow;
  final offsetX = col * width;
  final offsetY = row * height;
  final bumpSize = height / 4;

  var path = Path();
  path.moveTo(offsetX, offsetY);

  if (row == 0) {
    // top side piece
    path.lineTo(offsetX + width, offsetY);
  } else {
    // top bump
    path.lineTo(offsetX + width / 3, offsetY);
    path.cubicTo(
        offsetX + width / 6,
        offsetY - bumpSize,
        offsetX + width / 6 * 5,
        offsetY - bumpSize,
        offsetX + width / 3 * 2,
        offsetY);
    path.lineTo(offsetX + width, offsetY);
  }

  if (col == maxCol - 1) {
    // right side piece
    path.lineTo(offsetX + width, offsetY + height);
  } else {
    // right bump
    path.lineTo(offsetX + width, offsetY + height / 3);
    path.cubicTo(
        offsetX + width - bumpSize,
        offsetY + height / 6,
        offsetX + width - bumpSize,
        offsetY + height / 6 * 5,
        offsetX + width,
        offsetY + height / 3 * 2);
    path.lineTo(offsetX + width, offsetY + height);
  }

  if (row == maxRow - 1) {
    // bottom side piece
    path.lineTo(offsetX, offsetY + height);
  } else {
    // bottom bump
    path.lineTo(offsetX + width / 3 * 2, offsetY + height);
    path.cubicTo(
        offsetX + width / 6 * 5,
        offsetY + height - bumpSize,
        offsetX + width / 6,
        offsetY + height - bumpSize,
        offsetX + width / 3,
        offsetY + height);
    path.lineTo(offsetX, offsetY + height);
  }

  if (col == 0) {
    // left side piece
    path.close();
  } else {
    // left bump
    path.lineTo(offsetX, offsetY + height / 3 * 2);
    path.cubicTo(
        offsetX - bumpSize,
        offsetY + height / 6 * 5,
        offsetX - bumpSize,
        offsetY + height / 6,
        offsetX,
        offsetY + height / 3);
    path.close();
  }

  return path;
}

class ShapesPainter extends CustomPainter {
  final int maxRow;
  final int maxCol;
//  final double progress;

  ShapesPainter({this.maxRow, this.maxCol});

// this is the path used to clip the image and, then, to draw a border around it; here we actually draw the puzzle piece

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      // ..color = Color(0x80FFFFFF)\;
      ..color = Colors.black26
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;
    for (var i = 0; i < maxRow; i++) {
      for (var j = 0; j < maxCol; j++) {
        canvas.drawPath(getPiecePath(size, i, j, maxRow, maxCol), paint);
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
