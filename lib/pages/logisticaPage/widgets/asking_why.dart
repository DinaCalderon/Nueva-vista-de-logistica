import 'package:flutter/material.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/models/transportador_model.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';

Widget preguntaPorQue(PickingsProvider hacer, BuildContext context) {
  final elDeta  = estosDetalles.firstWhere((e) => e.detas!);
  final coments = hacer.queComents(elDeta.itemCode!);
  return Container(
    height: sh(1, context),
    width: sw(1, context),
    color: miTheme.white.withAlpha(235),
    child: Center(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: sw(0.02, context)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: sh(0.2, context),),
            Divider(
              thickness: sw(0.02, context),
              color: miTheme.third,
            ),
            SizedBox(height: sh(0.02, context)),
            Text(
              'Falata(n) ${elDeta.falta} unid. del cód. ${elDeta.itemCode} y debe definir el porqué.',
              style: TextStyle(
                fontSize: sh(0.03, context),
                fontWeight: FontWeight.bold,
                color: miTheme.primary
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: sh(0.03, context)),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => hacer.muestraLista(),
                  child: Container(
                    margin: EdgeInsets.only(right: sw(0.02, context)),
                    padding: EdgeInsets.all(sw(0.02, context)),
                    decoration: BoxDecoration(
                      color: elDeta.verLista! ?
                      miTheme.light :
                      miTheme.primary,
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: [
                        BoxShadow(
                          color: miTheme.primary.withAlpha(180),
                          blurRadius: 7,
                          offset: Offset(0, sh(0.005, context)),
                        )
                      ],
                    ),
                    child: Icon(
                      elDeta.verLista! ?
                      Icons.keyboard_arrow_up :
                      Icons.keyboard_arrow_down_sharp,
                      color: elDeta.verLista! ?
                      miTheme.primary :
                      miTheme.light,
                    ),
                  ),
                ),
                checkAll('Inexistencia', 'DEV01', elDeta.itemCode!, hacer, context),
                checkAll('Calidad'     , 'DEV02', elDeta.itemCode!, hacer, context),
                checkAll('Manipulado'  , 'DEV03', elDeta.itemCode!, hacer, context),
                checkAll('Pérdida'     , 'DEV04', elDeta.itemCode!, hacer, context),
                SizedBox(width: sw(0.02, context),)
              ],
            ),
            !elDeta.verLista! ? Container() :
            SizedBox(
              height: sh(0.4, context),
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: coments.length,
                itemBuilder: (BuildContext context, int index){
                  final item = coments[index];
                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          index == 0 ? Padding(
                            padding: EdgeInsets.symmetric(vertical: sh(0.02, context)),
                            child: Text('En la factura ${item.factura!}'),
                          ) : index-1 >= 0 ?  coments[index-1].factura == item.factura ?
                          Container() : Padding(
                            padding: EdgeInsets.symmetric(vertical: sh(0.02, context)),
                            child: Text('En la factura ${item.factura!}'),
                          ) : Container(),
                        ]
                      ),
                      Container(
                        padding: EdgeInsets.all(sw(0.02, context)),
                        margin: EdgeInsets.only(bottom: sh(0.01, context)),
                        decoration: BoxDecoration(
                          color: index.isOdd ? miTheme.white : miTheme.light,
                          boxShadow: [
                            BoxShadow(
                              color: miTheme.primary.withAlpha(180),
                              blurRadius: 15,
                              offset: Offset(0, sh(0.005, context)),
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text('${index+1}'),
                                checkWhy('Inexistencia', 'DEV01', item.puesto!, item.id!, hacer, context),
                                checkWhy('Calidad'     , 'DEV02', item.puesto!, item.id!, hacer, context),
                                checkWhy('Manipulado'  , 'DEV03', item.puesto!, item.id!, hacer, context),
                                checkWhy('Pérdida'     , 'DEV04', item.puesto!, item.id!, hacer, context)
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    hacer.preguntaRazon(null);
                  },
                  child: Container(
                    padding: EdgeInsets.all(sw(0.02, context)),
                    margin: EdgeInsets.only(top: sh(0.02, context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: miTheme.light
                    ),
                    child: const Text('Cancelar'),
                  ),
                ),
                SizedBox(width: sw(0.03, context),),
                GestureDetector(
                  onTap: () {
                    if (elConductor.comentarios!.any((e) => e.itemCode == elDeta.itemCode && e.comentario == '')) {
                      mostrarAlerta('Debe especificar todas las razones', context);
                    } else {
                      hacer.terminaPregunta(elDeta);
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.all(sw(0.02, context)),
                    margin: EdgeInsets.only(top: sh(0.02, context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: miTheme.light
                    ),
                    child: const Text('Aceptar'),
                  ),
                ),
                SizedBox(width: sw(0.03, context),),
              ],
            ),
            Divider(
              thickness: sw(0.02, context),
              color: miTheme.third,
            ),
          ],
        ),
      ),
    ),
  );
}

Widget checkAll(String titu, String razon, String item, PickingsProvider hacer, BuildContext context) {
  var estos = <ComentarioDevuelto>[];
  for (final i in elConductor.comentarios!) {
    if (i.itemCode == item) {
      estos.add(i);
    }
  }
  final ohYes = estos.every((e) => e.comentario == razon);
  final itemCode  = estosDetalles.firstWhere((e) => e.detas!).itemCode!;
  return GestureDetector(
    onTap: () => ohYes ? hacer.razonAll(itemCode, '') : hacer.razonAll(itemCode, razon),
    child: Padding(
      padding: EdgeInsets.only(
        left: sw(0.02, context),
        right: sw(0.02, context),
        bottom: sh(0.03, context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            ohYes ?
            Icons.check_box :
            Icons.crop_square_rounded,
            color: ohYes ? miTheme.primary : miTheme.third,
          ),
          Text(titu)
        ],
      ),
    ),
  );
}

Widget checkWhy(String titu, String razon, int puesto, String id, PickingsProvider hacer, BuildContext context) {
  final ohYes = elConductor.comentarios!.firstWhere((e) => e.puesto == puesto && e.id == id).comentario == razon;
  final itemCode  = estosDetalles.firstWhere((e) => e.detas!).itemCode!;
  return GestureDetector(
    onTap: () => ohYes ? hacer.razonOne(itemCode, puesto, id, '') : hacer.razonOne(itemCode, puesto, id, razon),
    child: Padding(
      padding: EdgeInsets.only(
        left: sw(0.02, context),
        right: sw(0.02, context),
        bottom: sh(0.03, context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            ohYes ?
            Icons.check_box :
            Icons.crop_square_rounded,
            color: ohYes ? miTheme.primary : miTheme.third,
          ),
          Text(titu)
        ],
      ),
    ),
  );
}