import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:task_grid/task_view/login_screen.dart';
import 'package:task_grid/task_view/navigation_barScreen.dart';
import 'package:task_grid/task_vm/task_vm.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox("Sports Tasks");
  await Hive.openBox("office Tasks");
  await Hive.openBox("HouseHold Tasks");
  await Hive.openBox("Other Tasks");
  runApp(
      ChangeNotifierProvider(

        create: (context)=> TaskVm(),
        child: const MyApp(),

      )
  );

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("  DAILY LIFE TASKS "),
      ),
    );
  }
}
