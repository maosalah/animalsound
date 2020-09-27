import 'dart:convert';
import 'dart:math';

import 'package:animals_sounds/models/animals.dart';
import 'package:flutter/material.dart';



  class Commun {


  Future<List<Animal>> getAllAnimals(BuildContext context) async {
    String jsonString = await DefaultAssetBundle.of(context)
        .loadString('assets/json/animals.json');

    var raw = json.decode(jsonString)["animals"] as List;
    return raw.map((tagJson) => Animal.fromJson(tagJson)).toList();
    // (raw as List).map((e) => Animal.fromJson(e)).toList();
  }


  List shuffle(List items) {
  var random = new Random();

  // Go through all elements.
  for (var i = items.length - 1; i > 0; i--) {

    var n = random.nextInt(i + 1);

    var temp = items[i];
    items[i] = items[n];
    items[n] = temp;
  }

  return items;
}

}
