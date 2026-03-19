import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OtherTasksScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _OtherTasksScreen();
}
class _OtherTasksScreen extends State<OtherTasksScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.animation_rounded),title: const Text("Other Tasks"),),

    );
  }

}