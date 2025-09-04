import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:flutter/material.dart';

/// mejorarla con una buena interfaz grafica
void showIndications(BuildContext context, String title, String contenido){
  showDialog(
    context: context,
    builder: (BuildContext context){
      return AlertDialog(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(32.0))
        ),
        title: Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: miTheme.fourth,
            borderRadius: BorderRadius.circular(40.0)
          ),
          child: SizedBox(
            width: sw(0.4, context),
            child: Text(
              title,
              maxLines: 3,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.0,
                color: Theme.of(context).primaryColor,
                overflow: TextOverflow.ellipsis
              ),
            ),
          ),
        ),
        
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Divider(
              color: miTheme.normal,
              height: 4.0,
            ),
            Container(
              margin: const EdgeInsets.all(10.0),
              child: Text(
                contenido,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sh(0.015, context),
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.0),
                side: BorderSide(color: Theme.of(context).primaryColor)
              ),
            ),
            child: Text(
              '¡Ok!', 
              style: TextStyle(
                color: miTheme.white
              ),
            ),
            onPressed: (){
              Navigator.of(context).pop();
            },
          )
        ],
      );
    }
  );
}