import 'dart:collection';
import 'dart:convert';

import 'package:animals_sounds/models/animals.dart';
import 'package:animals_sounds/screens/widget/AnimalList.dart';
import 'package:flutter/material.dart';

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
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: start
            ? FlatButton(
                child: Text("start"),
                onPressed: () async {
                  _animals = await _getAllAnimals(context);
                  setState(() {
                    start = false;
                  });
                })
            : PageView(children: _animalsPages()
                // [
                //   AnimalList(animals: _animals,),
                // ],

                ),
      ),
    );
  }

  List<Widget> _animalsPages() {
    // print(animals);
    List widgets = new List<Widget>();
    // widgets.add(Text("aaaa"));
    final pageCount = _animals.length / 6;

    for (var i = 0; i < pageCount.ceil(); i++) {
      // _animalsPart.clear();
      List<Animal> _animalsPart = List<Animal>();
      for (var j = 0; j < 6; j++) {
        if (j + (i * 6) < _animals.length)
          _animalsPart.add(_animals[j + (i * 6)]);
      }

      final AnimalList _animalList = new AnimalList(
        animals: _animalsPart,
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
