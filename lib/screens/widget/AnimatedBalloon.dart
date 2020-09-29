import 'dart:async';
import 'dart:math';

import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';

class AnimatedBalloon extends StatefulWidget {
  const AnimatedBalloon({Key key, this.top, this.left, @required this.removeBalloon}) : super(key: key);
  final left;
  final top;
    final Function removeBalloon;
  @override
  _AnimatedBalloonState createState() => _AnimatedBalloonState();
}

class _AnimatedBalloonState extends State<AnimatedBalloon>
    with SingleTickerProviderStateMixin {
  final FlareControls controls = FlareControls();
  FlareCompletedCallback callback;

  AudioCache audioCache = AudioCache();
  AudioPlayer player = AudioPlayer();
  AnimationController _controller;
  Animation<double> _animationFloatUp;
  Animation<double> _animationGrowSize;

  double _balloonHeight;
  double _balloonWidth;
  double _balloonLeftLocation = 0.0;
  double _balloonBottomLocation;
  
  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(duration: Duration(seconds: 25), vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _balloonHeight = MediaQuery.of(context).size.height / 2;
    _balloonWidth = MediaQuery.of(context).size.height / 3;
    _balloonBottomLocation = MediaQuery.of(context).size.height + widget.top;
    _balloonLeftLocation = MediaQuery.of(context).size.width;

    _animationFloatUp =
        Tween(begin: _balloonBottomLocation, end: -600.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 1.0, curve: Curves.decelerate),
      ),
    );

    if (_controller.isCompleted) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  void _playSuccessAnimation() {
    controls.play("pop");
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget addBalloon(){
  List colors = ["blue.flr","green.flr", "orange.flr", "purpule.flr","rose.flr", "yellow.flr"];
  final animationName = colors[Random().nextInt(colors.length)];
  return  FlareActor(
            "assets/flr/"+animationName,
            alignment: Alignment.center,
            fit: BoxFit.contain,
            animation: "stand",
            controller: controls,
            callback: (name) {
                        print("aaaaaaa");
                      //  widget.removeBalloon(widget);
                  }
          );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationFloatUp,
      builder: (context, child) {
        return Positioned(
          child: child,
          top: _animationFloatUp.value,
          left: widget.left,
        );
      },
      child: GestureDetector(
        child: Container(
          width: 100,
          height: 100,
          child: addBalloon(),
        ),
        onTap: () async {
          controls.play("pop");
          Timer(Duration(milliseconds: 200), () =>    
          widget.removeBalloon(widget));
            // if (player != null) player.stop();
                        player = await audioCache.play("audio/balloonpop.mp3");
        },
      ),
    );
  }
}
