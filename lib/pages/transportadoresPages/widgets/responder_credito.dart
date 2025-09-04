import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';

Future<bool?> esCredito(BuildContext context) async {
  bool ? esCredito;

  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context){
      final hacer = Provider.of<PickingsProvider>(context, listen: true);
      return AlertDialog(
        insetPadding: EdgeInsets.all(sw(0.01, context)),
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
            'Esta factura tiene crédito, ¿se va a registrar un Pronto Pago?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: sh(0.018, context),
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('No'),
            onPressed: (){
              esCredito = false;
              hacer
              ..esProntoPago(hacer.estaFactura().docEntry!, true)
              ..esCredito(hacer.estaFactura().docEntry!, false)
              ;
            },
          ),
          TextButton(
            child: const Text('Si'),
            onPressed: (){
              esCredito = true;
              hacer
              ..esProntoPago(hacer.estaFactura().docEntry!, false)
              ..esCredito(hacer.estaFactura().docEntry!, true)
              ;
            },
          ),
          TextButton(
            child: const Text('Cancelar'),
            onPressed: (){
              esCredito = null;
            },
          )
        ],
      );
    }
  );

  return esCredito;
}