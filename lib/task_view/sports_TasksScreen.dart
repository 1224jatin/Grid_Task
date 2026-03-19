import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SportsTasksScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _SportsTasksScreen();
}
class _SportsTasksScreen extends State<SportsTasksScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading:
      Icon(Icons.sports_cricket_outlined),title: const Text("Sports Tasks"),),

    );
  }

}