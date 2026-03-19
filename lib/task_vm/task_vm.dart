import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class TaskVm extends ChangeNotifier{
final box = Hive.box("Tasks");
 List get tasks => box.values.toList();
 
 void addTask(Map task){
   box.add(tasks);
     notifyListeners();
 }
 void removeTask(int index){
   box.deleteAt(index);
 notifyListeners();
 }
}

Color priorityColors(String taskPriority){
  switch (taskPriority){
    case "High":
      return Colors.red;
    case "Medium":
      return Colors.yellow;
    case "low" :
      return Colors.green;
      default:
        return Colors.blueGrey;
  }
}
