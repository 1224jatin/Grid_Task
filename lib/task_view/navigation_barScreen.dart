import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_grid/task_view/profile.dart';
import 'Show_TaskScreen.dart';
import 'add_TaskScreen.dart';

class NavigationBarScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _NavigationBarScreen();
}
class _NavigationBarScreen extends State<NavigationBarScreen>{
  List navigationItems =[ShowTaskscreen(),AddTaskscreen(),Profile()];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: navigationItems[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.house_outlined), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined),label: "ADD"),
        BottomNavigationBarItem(icon: Icon(Icons.person_2), label: "Profile"),
      ],
      currentIndex: selectedIndex ,
      onTap: (index){
        setState(() {
          selectedIndex= index;
        });
      }
      ,
      selectedItemColor: Colors.lightBlueAccent,
      backgroundColor: Colors.black12,
      unselectedItemColor: Colors.pink,),


    );
  }

}