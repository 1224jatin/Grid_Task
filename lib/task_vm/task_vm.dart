import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class TaskVm extends ChangeNotifier {
  final sportsBox = Hive.box("Sports Tasks");
  List get sportsTasks => sportsBox.values.toList();

  void addsports(Map sportsTask){
    sportsBox.add(sportsTask);
    notifyListeners();
  }

  final officeBox = Hive.box("office Tasks");
  List get officeTasks => officeBox.values.toList();

  void addOffice(Map officeTask){
    officeBox.add(officeTask);
    notifyListeners();
  }

  final HouseHoldBox = Hive.box("HouseHold Tasks");
  List get houseHoldTasks => HouseHoldBox.values.toList();

  void addHouseHold(Map houseHold){
    HouseHoldBox.add ( houseHold);
    notifyListeners();
  }

  final othersTasksBox = Hive.box("Other Tasks");
  List get OtherTasks => othersTasksBox.values.toList();

  void addOtherTask(Map otherTasks){
    othersTasksBox.add( otherTasks);
    notifyListeners();
  }


  Color priorityColors(String taskPriority) {
    switch (taskPriority) {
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
}

