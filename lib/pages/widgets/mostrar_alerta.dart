import 'package:flutter/material.dart';

void mostrarAlerta(String data, BuildContext context) {
  showDialog(context: context, builder: (BuildContext context){
    return AlertDialog(
      title: Text(data, textAlign: TextAlign.center,),
    );
  });
}