import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/models/voucher_model.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/int_format.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UnComprobante extends StatelessWidget {
  final Comprobante vou;
  const UnComprobante({super.key, required this.vou});

  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    return Stack(
      children: [
        GestureDetector(
          onTap: () {
            if (vou.banco != 'Nota Crédito') {
              hacer.quiereAgregarVoucher(vou);
            } else {
              basicAlert(context, 'Atención', 'Una nota crédito no se puede editar, ¿desea eliminarla?', (){
                hacer.eliminaVoucher(vou.numero!);
              });
            }
            // hacer.quieroActualizar(vou);
          },
          child: Container(
            padding: EdgeInsets.all(sw(0.02, context)),
            margin: EdgeInsets.only(
              left: sw(0.02, context),
              right: sw(0.02, context),
              top: sw(0.02, context),
            ),
            decoration: BoxDecoration(
              color: miTheme.light,
              borderRadius: BorderRadius.circular(sw(0.01, context)),
            ),
            // width: sw(0.8, context),
            child: Column(
              children: [
                _fila('Valor:', '\$${vou.valor!}'.formatDecimal(), context),
                _fila('Banco:', vou.banco!, context),
                _fila('Fecha:', vou.fecha!, context),
                _fila('Referencia:', vou.numero!, context),
                _fila('Observación:', vou.observaciones?? '', context),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: GestureDetector(
            onTap: () {
              hacer.voyAmostrar(vou.imagen!);
            },
            child: Icon(
              Icons.photo,
              color: miTheme.primary,
              size: sw(0.065, context),
            ),
          )
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: GestureDetector(
            onTap: () {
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
                            'Realmente quiere borrar este comprobante?',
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
                          Navigator.of(context).pop();
                        },
                      ),
                      TextButton(
                        child: const Text('Si'),
                        onPressed: (){
                          hacer.eliminaVoucher(vou.numero!);
                          Navigator.of(context).pop();
                        },
                      )
                    ],
                  );
                }
              );
            },
            child: Icon(
              Icons.delete,
              color: miTheme.red.withAlpha(175),
              size: sw(0.065, context),
            ),
          )
        ),
      ]
    );
  }
}

Widget _fila(String titu, String data, context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text(
        titu,
        textAlign: TextAlign.left,
        style: TextStyle(
          color: miTheme.secundary,
          fontWeight: FontWeight.bold
        ),
      ),
      SizedBox(
        width: sw(0.5, context),
        child: Text(
          data,
          textAlign: TextAlign.right,
          style: TextStyle(
            fontSize: sh( titu == 'Valor:' ? 0.035 : 0.03, context),
            fontWeight: FontWeight.bold,
            color: titu == 'Valor:' ? miTheme.primary : miTheme.mid,
            overflow: TextOverflow.ellipsis
          ),
        ),
      ),
    ],
  );
}