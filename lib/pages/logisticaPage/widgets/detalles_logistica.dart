import 'package:flutter/material.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/models/transportador_model.dart';
import 'package:contados_logistica/utils/the_theme.dart';

class CartaPick extends StatelessWidget {
  const CartaPick({super.key, required this.dato});
  final PorTransportador dato;
  @override
  Widget build(BuildContext context) {
    var picks = '';
    for (var pick in dato.picks!) {
      picks = picks == '' ? pick : '$picks, $pick';
    }
    return Card(
      elevation: sw(0.02, context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      shadowColor: miTheme.primary,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Container(
          color: miTheme.white,
          padding: EdgeInsets.all(sw(0.02, context)),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${dato.nombre!.split(' ')[0].toUpperCase()} ${dato.nombre!.split(' ')[1].toUpperCase()}',
                    style: TextStyle(
                      fontSize: sh(0.03, context),
                      fontWeight: FontWeight.bold,
                      color: miTheme.primary
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: columnaTitulos(context),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: columnaContenido(context, dato),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(
                      left: sw(0.04, context),
                      top: sw(0.02, context)
                    ),
                    child: textoBasico(context, picks)
                  )
                ],
              ),
            ]
          ),
        ),
      ),
    );
  }

  List<Widget> columnaTitulos (BuildContext context) {
    final list = ['Placa', 'Cant. Picks', 'Cant. Items'];
    var listW = <Widget>[];
    for (var i = 0; i < list.length; i++) {
      listW.add(
        Container(
          padding: EdgeInsets.only(left: sw(0.02, context)),
          width: sw(0.35, context),
          color: i.isOdd ? miTheme.light : null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              textoBasico(context, list[i]),
              textoBasico(context, ':'),
            ],
          )
        )
      );
    }
    return listW;
  }
  
  List<Widget> columnaContenido (BuildContext context, PorTransportador dato) {
    final list = [dato.placa!, '${dato.picks!.length}', '${dato.detalles!.length}'];
    var listW = <Widget>[];
    for (var i = 0; i < list.length; i++) {
      listW.add(
        Container(
          padding: EdgeInsets.only(right: sw(0.02, context)),
          width: sw(0.55, context),
          color: i.isOdd ? miTheme.light : null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              textoBasico(context, list[i]),
            ],
          )
        )
      );
    }
    return listW;
  }

  Widget textoBasico(BuildContext context, String data) {
    return SizedBox(
      child: Text(
        data,
        textAlign: TextAlign.left,
        maxLines: 10,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: miTheme.mid,
          fontSize: sh(0.02, context),
          overflow: TextOverflow.ellipsis
        ),
      ),
    );
  }

  Widget miniText(String data, BuildContext context) => Text(
    data,
    style: TextStyle(
      fontSize: sh(0.01, context),
      color: miTheme.white,
      fontWeight: FontWeight.bold
    )
  );
}