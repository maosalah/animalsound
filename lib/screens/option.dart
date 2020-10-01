import 'package:flutter/material.dart';

class OptionScreen extends StatefulWidget {
  OptionScreen({Key key}) : super(key: key);

  @override
  _OptionScreenState createState() => _OptionScreenState();
}

class _OptionScreenState extends State<OptionScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
       child: Text("option"),
    );
  }
}