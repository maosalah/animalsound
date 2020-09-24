import 'dart:collection';
import 'dart:convert';

import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/AnimalList.dart';
import 'package:animals_sounds/screens/widget/fancyButton.dart';
import 'package:animals_sounds/screens/widget/textShadaw.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Index extends StatefulWidget {
  Index({Key key}) : super(key: key);

  @override
  _IndexState createState() => _IndexState();
}

class _IndexState extends State<Index> {
  List<Animal> _animals = List<Animal>();
  bool start = true;
  @override
  void initState() {
    _getAllAnimals(context).then((animals) {
      setState(() {
        _animals = animals;
      });

      print("data -==-------------------");
    });

    super.initState();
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
        child: Stack(children: [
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
                      child: ShadowText(
                    "Sounds",
                         style: TextStyle(fontFamily: "PWChildren", fontSize: 40,fontWeight: FontWeight.bold,  color: Colors.black)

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
          ),
          Positioned(
            top: 100,
            left: 0,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height - 100,
            child: PageView(pageSnapping: true, children: _animalsPages()),
          ),
        ]),
      ),
    );
  }

  List<Widget> _animalsPages() {
    // print(animals);
    final countPerPage = 6;
    List widgets = new List<Widget>();
    // widgets.add(Text("aaaa"));
    final pageCount = _animals.length / countPerPage;

    for (var i = 0; i < pageCount.ceil(); i++) {
      // _animalsPart.clear();
      List<Animal> _animalsPart = List<Animal>();
      for (var j = 0; j < countPerPage; j++) {
        if (j + (i * 6) < _animals.length)
          _animalsPart.add(_animals[j + (i * countPerPage)]);
      }

      final AnimalList _animalList = new AnimalList(
        animals: _animalsPart,
        sound: "sound",
      );
      widgets.add(_animalList);
    }

    print(widgets.length);

    return widgets;
  }

  Future<List<Animal>> _getAllAnimals(BuildContext context) async {
    String jsonString = await DefaultAssetBundle.of(context)
        .loadString('assets/json/animals.json');

    var raw = json.decode(jsonString)["animals"] as List;
    return raw.map((tagJson) => Animal.fromJson(tagJson)).toList();
    // (raw as List).map((e) => Animal.fromJson(e)).toList();
  }
}
