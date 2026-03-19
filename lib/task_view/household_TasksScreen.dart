import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HouseholdTasksScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _HouseholdTasksScreen();
}
class _HouseholdTasksScreen extends State<HouseholdTasksScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.house_outlined),title: const Text("House Hold Tasks"),),

    );
  }

}