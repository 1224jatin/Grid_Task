import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../task_vm/task_vm.dart';
import 'Show_TaskScreen.dart';
import 'navigation_barScreen.dart';

class LoginScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _LoginScreen();
}
class _LoginScreen extends State<LoginScreen>{
  String id = "ts";
  int pass = 9 ;
  TextEditingController idController = TextEditingController();
  TextEditingController passController = TextEditingController();
  final Formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       leading: Icon(Icons.login),
       title: const Text("Login"),backgroundColor: Colors.deepPurple,
     ),
       body: SingleChildScrollView(
         child: Form(key: Formkey,
         child: Container(
           child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
             crossAxisAlignment: CrossAxisAlignment.center,
           children: [
             Card(color: Colors.black12 ,
           child:
           TextFormField(
             controller: idController,
             decoration: InputDecoration(
                 label: const Text("ID")
             ),validator: (value){
               if (idController.text.isEmpty){
                 return "Id Cannot be empty";
               }
               else{
                 return null ;
               }
           },
           ),),
             Card(
               color: Colors.black12,
               child: TextFormField(
                 controller: passController,
                 decoration: InputDecoration(
                   label: const Text("Password")
                 ),
                 validator: (value){
                   if ( int.tryParse(passController.text) == null){
                     return "Password cannot be Empty";
                   }
                   else{
                     return null;
                   }
                 },
               ),
             ),
             ElevatedButton(onPressed: (){
               if (idController.text == id && int.tryParse(passController.text) == pass ){
                 Navigator.pushReplacement(context,
                     MaterialPageRoute(builder: (context)=>NavigationBarScreen()));
               }else {
                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("id pass is not matched ")));
               }
             }, child: const Text("Submit"))

           ],
           ),
         ),)
       ),
   );
  }

}