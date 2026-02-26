import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/calendar_screen.dart';

void main() {

  runApp(MyApp());

}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return GetMaterialApp(

      debugShowCheckedModeBanner: false,

      title: "Calendario GetX",


      theme: ThemeData(

        primarySwatch: Colors.indigo,

        scaffoldBackgroundColor:
        Colors.grey[100],

        appBarTheme: AppBarTheme(

          backgroundColor: Colors.indigo,

          foregroundColor: Colors.white,

        ),

      ),


      home: CalendarScreen(),

    );

  }

}