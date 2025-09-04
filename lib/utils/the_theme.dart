import 'package:flutter/material.dart';

class ThemeTrans {

  ThemeTrans({
    required this.primary,
    required this.mid,
    required this.normal,
    required this.secundary,
    required this.light,
    required this.third,
    required this.fourth,
    required this.red,
    required this.lGreen,
    required this.green,
    required this.mGreen,
    required this.dGreen,
    required this.white
  });
  
  ///Colors.blueGrey[800]
  Color primary;
  ///Colors.blueGrey[700]
  Color mid;
  ///Colors.blueGrey
  Color normal;
  ///Colors.blueGrey[400]
  Color secundary;
  ///Colors.blueGrey[200]
  Color third;
  ///Colors.blueGrey[100]
  Color fourth;
  ///Colors.blueGrey[50]
  Color light;
  ///Colors.white
  Color white;
  ///Colors.red[800]
  Color red;
  ///Colors.greenAccent[200]
  Color lGreen;
  ///Colors.greenAccent[400]
  Color green;
  ///Colors.greenAccent[600]
  Color mGreen;
  ///Colors.greenAccent[700]
  Color dGreen;
}

final miTheme = ThemeTrans(
  dGreen: Colors.greenAccent.shade700,
  mGreen: Colors.greenAccent.shade400,
  green: Colors.greenAccent.shade200,
  lGreen: Colors.greenAccent.shade100,
  red: Colors.red.shade800,
  white: Colors.white,
  primary: Colors.blueGrey.shade800,
  mid: Colors.blueGrey.shade700,
  normal: Colors.blueGrey,
  secundary: Colors.blueGrey.shade400,
  third: Colors.blueGrey.shade200,
  fourth: Colors.blueGrey.shade100,
  light: Colors.blueGrey.shade50,
);