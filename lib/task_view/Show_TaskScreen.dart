import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_grid/task_view/profile.dart';
import 'package:task_grid/task_view/sports_TasksScreen.dart';

import 'add_TaskScreen.dart';
import 'household_TasksScreen.dart';
import 'office_TasksScreen.dart';
import 'other_TasksScreen.dart';

class ShowTaskscreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _ShowTaskscreen();
}
class _ShowTaskscreen extends  State<ShowTaskscreen>{
  List<String> TaskType =["Sports","Office", "House Hold","Other Tasks "];

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GridView.builder(gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
              shrinkWrap: true,
              itemCount: TaskType.length,
              itemBuilder: (context,index) {
            return GestureDetector(child: Container(
              height: 200 , width:   300  ,
              child:  Card(
                color: Colors.blueGrey,
                child: Text(TaskType[index]),
              ) ,
            ),onTap: (){
              if(index == 0 ){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> SportsTasksScreen() ));
              } else if (index == 1){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> HouseholdTasksScreen()));
              }else if (index == 2 ){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> OfficeTasksScreen() ));
              }else if ( index == 3){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> OtherTasksScreen()));
              }
            },);
          }),

        ],
      ),


    ),

    );
  }

}