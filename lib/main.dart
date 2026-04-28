import 'package:flutter/material.dart';
import 'view/view_compania.dart';


void main(){
  runApp(MiApp());
}

class MiApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora de Edad',
      theme: ThemeData(primaryColor: Colors.deepOrangeAccent),
      home: SueldoApp(),
    );
  }
}


