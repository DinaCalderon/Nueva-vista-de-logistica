import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:flutter/material.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:provider/provider.dart';

///RETORNA UN DOUBLE RESPONSIVO PARA EL ANCHO
double sw(double d, BuildContext context) => MediaQuery.of(context).size.width*d;


///RETORNA UN DOUBLE RESPONSIVO PARA EL ALTO
double sh(double d, BuildContext context) => MediaQuery.of(context).size.height*d;

void showIndications(
  BuildContext context,
  [String title = 'Error', String contenido = 'vuelva a intentarlo']
){
  showDialog(
    context: context,
    builder: (BuildContext context){
      return AlertDialog(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0))
        ),
        title: Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: miTheme.fourth,
            borderRadius: BorderRadius.circular(40.0)
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: sh(0.018, context),
              color: miTheme.primary,
              fontWeight: FontWeight.w500,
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
              margin: EdgeInsets.symmetric(vertical: sh(0.002, context)),
              child: Text(
                contenido,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sh(0.014, context),
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            child: Text('¡Ok!', style: TextStyle(color: miTheme.primary),),
            onPressed: (){
              Navigator.of(context).pop();
            },
          )
        ],
      );
    }
  );
}

void basicAlert(
  BuildContext context, 
  String title, 
  String contenido,
  Function hacerEsto
){
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context){
      return AlertDialog(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0))
        ),
        title: Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: miTheme.fourth,
            borderRadius: BorderRadius.circular(40.0)
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: sh(0.018, context),
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w500,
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
              margin: EdgeInsets.symmetric(vertical: sh(0.002, context)),
              child: Text(
                contenido,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sh(0.014, context),
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('No'),
            onPressed: (){
              Provider.of<PickingsProvider>(context, listen: false).cambiar(false);
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: const Text('Si'),
            onPressed: (){
              Navigator.of(context).pop();
              hacerEsto();
            },
          ),
        ],
      );
    }
  );
}