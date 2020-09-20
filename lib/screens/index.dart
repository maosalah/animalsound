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
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {/* Write listener code here */},
          child: Icon(
            Icons.skip_previous,
            color: Colors.black, // add custom icons also
          ),
        ),
        centerTitle: true,
        title: Text(
          "Sound App",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          // IconButton(
          //   icon: Icon(
          //     Icons.settings,
          //     color: Colors.black,
          //   ),
          //   onPressed: () {
          //     // do something
          //   },
          // ),
          IconButton(
            icon: Icon(
              Icons.skip_next,
              color: Colors.black,
            ),
            onPressed: () {
              // do something
            },
          )
        ],
        backgroundColor: Colors.white38,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/back.jpeg"),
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
            : PageView(pageSnapping: true, children: _animalsPages()),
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
