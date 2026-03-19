import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddTaskscreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _AddTaskscreen();
}
class _AddTaskscreen extends State<AddTaskscreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.add_box_outlined),
        title: const Text("Add Task"),),
    );
  }

}

