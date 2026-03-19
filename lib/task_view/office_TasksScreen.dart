import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OfficeTasksScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _OfficeTasksScreen();
}
class _OfficeTasksScreen extends State<OfficeTasksScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.cases),title: const Text("office Tasks"),),

    );
  }

}