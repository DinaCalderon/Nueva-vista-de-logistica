import 'package:flutter/material.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';

void preguntaCobrarFacturas(PickingsProvider hacer, String pick, BuildContext context) {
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
                'Quiere cobrar todas las facturas sin cobrar, del ${hacer.esBase(pick) ? 'cargue' : 'picking'} $pick ?',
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
            onPressed: (){
              hacer.cobrarFacurasSinCobrar(pick);
              Navigator.of(context).pop();
            },
            child: const Text('Si'),
          )
        ],
      );
    }
  );
}