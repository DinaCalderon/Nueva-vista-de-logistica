import 'package:contados_logistica/pages/webview_page.dart';
import 'package:flutter/material.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';

void preguntaIniciaRuta(PickingsProvider hacer, BuildContext context) {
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
            'Alerta',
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
                'Al iniciar ruta no podrá agregar más picks o cargues, ¿desea continuar?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sh(0.02, context),
                  fontWeight: FontWeight.bold,
                  color: miTheme.primary
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('No'),
            onPressed: (){
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: const Text('Si'),
            onPressed: (){
              hacer.iniciarRuta(true);
              Navigator.of(context).pop();
              preguntaIniciaConsulta(context);
            },
          )
        ],
      );
    }
  );
}

void preguntaIniciaConsulta(BuildContext context) {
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
            'Importante',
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
                'Ya completó el formulario de Inspección Preoperacional de Contratistas?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sh(0.02, context),
                  fontWeight: FontWeight.bold,
                  color: miTheme.primary
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('No'),
            onPressed: (){
              Navigator.of(context).pop();
              Navigator.push(context, MaterialPageRoute(builder: (context) => const WebviewPage()));
            },
          ),
          TextButton(
            child: const Text('Si'),
            onPressed: (){
              Navigator.of(context).pop();
            },
          )
        ],
      );
    }
  );
}