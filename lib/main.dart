import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ramadan_schedule_app/tasbih_counter_page.dart';

import 'home_page.dart';

void main(){
  runApp(RamanadanApp());
}

class RamanadanApp extends StatefulWidget {
   RamanadanApp({Key? key}) : super(key:key);

  @override
  State<RamanadanApp> createState() => _MyAppState();
  }

  class _MyAppState extends State<RamanadanApp> {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: TasbihCounterPage(),
      );
    }

  }