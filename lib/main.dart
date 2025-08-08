import 'package:arm_robot/presentation/arm_robot.dart';
import 'package:flutter/material.dart';

import 'helper/cache_helper.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      color: Colors.grey,

      debugShowCheckedModeBanner: false,
      theme: ThemeData(



      ),
      home: Scaffold(

          appBar: AppBar(
            title: Text("Robot Arm Control Panel"),
          ),
          body: const ArmRobot()),
    );
  }
}


