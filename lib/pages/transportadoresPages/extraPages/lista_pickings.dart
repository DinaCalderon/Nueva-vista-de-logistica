import 'package:flutter/material.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/transportadoresPages/lista_detalles_page_base.dart';
import 'package:contados_logistica/pages/transportadoresPages/widgets/cobrar_facturas.dart';
import 'package:contados_logistica/pages/transportadoresPages/widgets/eliminar_pick.dart';
import 'package:contados_logistica/pages/transportadoresPages/lista_detalles_page.dart';

import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/utils/int_format.dart';

Widget laLista(PickingsProvider hacer, List<List<String>> listaPicks, BuildContext context) {
  return ListView.builder(
    physics: const BouncingScrollPhysics(),
    padding: EdgeInsets.only(bottom: sh(0.2, context)),
    itemCount: listaPicks.length,
    itemBuilder: (BuildContext context, int index) {
      // final totalDevSin   = hacer.totalDevSinIva  (elData[0]);
      final elData          = listaPicks[index];
      var cantPicks         = hacer.picksCounter    (elData[0]);
      final total           = hacer.totalPick       (elData[0]);
      final totalSinIva     = hacer.totalPickConDes (elData[0]);
      final totalIva        = hacer.totalIvaIni     (elData[0]);
      final totalDev        = hacer.totalDevSin     (elData[0]);
      final totalCredito    = hacer.totalCredis     (elData[0]);
      final totalActuIva    = hacer.totalActuIvaPick(elData[0]);
      final totalActuSin    = hacer.totalActualSin  (elData[0]);
      final totalDesActu    = hacer.totalDescus     (elData[0]);
      final totalCargue     = hacer.totalPrice      (elData[0]);
      final estePick        = lasListas.where((e) => e.uHBTCodAlistamient == elData[0]).toList();
      final esBase          = estePick.first.esBase!;
      final hayDevs         = estePick.any((e) => e.detalle!.any((e) => e.quantity! != e.limit!));
      final hayCobrados     = estePick.any((e) => e.checked! && !e.credito!);
      final hayPronto       = estePick.any((e) => e.prontoPago!);
      final credi           = estePick.any((e) => e.credito!);
      return Column(
        children: [
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  if (!enRuta) {
                    showIndications(context, 'Error', 'Debe iniciar ruta par continuar');
                  } else {
                    hacer.pickActual(estePick.first.uHBTCodAlistamient!);
                    hacer.guardaTotal(estePick.first.uHBTCodAlistamient!, '$total');
                    hacer.crearListaPicks(pickActu);
                    hacer.filtrarPicks('');
                    hacer.apagaBoton();
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return estePick.first.esBase! ? const DetallesPageBase() : const DetallesPage();
                    }));
                  }
                },
                child: Container(
                  margin: EdgeInsets.all(sw(0.02, context)),
                  padding: EdgeInsets.all(sw(0.02, context)),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: miTheme.light
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${estePick.first.esBase! ? 'B ' : 'T '}${estePick.first.uHBTCodAlistamient!}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: miTheme.primary,
                              fontSize: sh(0.025, context)
                            ),
                          ),
                          muestraReenvio(hacer, context, estePick.first.uHBTCodAlistamient!),
                          Text('$cantPicks facturas - ${hacer.yaCobrado(elData[0])} recaudos'),
                        ],
                      ),
                      SizedBox(height: sh(0.02, context),),
                      !esBase ? Container() :
                      BasicRow(valor: totalSinIva, titu: 'Subtotal Cargue: ',),
                      !esBase ? Container() :
                      BasicRow(valor: totalIva, titu: 'IVA Cargue: ',),
                      BasicRow(valor: total, titu: 'Total ${esBase ? 'Cargue' : 'Picking'}: ',),
                      !hayDevs ? Container() :
                      Divider(thickness: sw(0.005, context),),
                      !hayDevs ? Container() :
                      BasicRow(valor: totalDev, titu: 'Notas Crédito: ',),
                      !esBase ? Container() : !credi ? Container() :
                      Divider(thickness: sw(0.005, context),),
                      !esBase ? Container() : !credi ? Container() :
                      BasicRow(valor: totalCredito, titu: 'Créditos: '),
                      !hayCobrados ? Container() :
                      Divider(thickness: sw(0.005, context),),
                      !hayCobrados || !esBase ? Container() :
                      BasicRow(valor: totalActuSin, titu: 'Ya recaudado: ',),
                      !esBase || !hayPronto || !(totalDesActu > 10) ? Container() :
                      BasicRow(valor: totalDesActu, titu: 'Descuento: ',),
                      !esBase || !hayCobrados || totalActuIva == 0 ? Container() :
                      BasicRow(valor: totalActuIva, titu: 'IVA: ',),
                      !esBase ? Container() : !hayCobrados ? Container() :
                      Divider(thickness: sw(0.005, context), height: sh(0.01, context),),
                      !esBase ? Container() : !hayCobrados ? Container() :
                      Divider(thickness: sw(0.005, context), height: sh(0.01, context),),
                      !hayCobrados ? Container() :
                      BasicRow(valor: totalCargue, titu: 'Total Recaudado: ',),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: sw(0.04, context),
                bottom: sw(0.04, context),
                child: enRuta ?
                hacer.todoCobrado(elData[0]) ?
                Container() :
                GestureDetector(
                  onTap: () => preguntaCobrarFacturas(hacer, elData[0], context),
                  child: Container(
                    padding: EdgeInsets.all(sw(0.02, context)),
                    decoration: BoxDecoration(
                      color: miTheme.primary,
                      borderRadius: BorderRadius.circular(sw(0.1, context))
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.monetization_on,
                          size: sw(0.05, context),
                          color: miTheme.light,
                        ),
                        Text(
                          'Cobrar',
                          style: TextStyle(
                            fontSize: sh(0.01, context),
                            color: miTheme.light
                          ),
                        )
                      ],
                    ),
                  ),
                ) : Container()
              ),
              Positioned(
                right: 0,
                top: 0,
                child: GestureDetector(
                  onTap: () => preguntaBorrarPick(hacer, estePick.first, context),
                  child: Icon(
                    Icons.delete,
                    color: miTheme.primary,
                    size: sh(0.03, context),
                  ),
                ),
              )
            ],
          ),
          reenvPick(hacer, context, estePick.first.uHBTCodAlistamient!)
        ],
      );
    }
  );
}

class BasicRow extends StatelessWidget {
  const BasicRow({
    super.key,
    required this.valor,
    required this.titu,
  });
  final String titu;
  final int valor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(titu),
        SizedBox(
          width: sw(0.5, context),
          child: Text(
            '${titu.contains('Descuento') ? '- ' : ''}${'\$$valor'.formatDecimal()}',
            style: _style(context),
            textAlign: TextAlign.end,
          ),
        )
      ],
    );
  }
}

TextStyle _style (BuildContext context) {
  return TextStyle(
    fontSize: sh(0.03, context),
    fontWeight: FontWeight.bold,
    color: miTheme.primary
  );
}

Widget reenvPick (PickingsProvider hacer, BuildContext context, String pick) {
  final losReenv = lasListasReenv.where((e) => e.uHBTCodAlistamient == pick);
  final muestroEsto = <Widget>[];
  for (final i in losReenv) {
    muestroEsto.add(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: (){
                    hacer.queReenv('');
                    hacer.quitarFactura(false, i.docEntry!);
                  },
                  child: Icon(
                    Icons.refresh_rounded,
                    color: miTheme.primary,
                  ),
                ),
                Text('  ${i.docNum!}'),
              ],
            ),
            Text('\$${hacer.totalReen(i.docEntry!)}'.formatDecimal())
          ]
        ),
        Text(i.cardName!.toUpperCase()),
        SizedBox(height: sh(0.01, context),)
      ],
    ));
  }
  return !muestraReenv.contains(pick) ? Container() :
  Container(
    padding: EdgeInsets.only(
      left: sw(0.02, context),
      right: sw(0.02, context),
      bottom: sh(0.025, context)
    ),
    child: Column(
      children: muestroEsto,
    ),
  );
}

Widget muestraReenvio (PickingsProvider hacer, BuildContext context, String pick) {
  return lasListasReenv.isNotEmpty && lasListasReenv.any((e) => e.uHBTCodAlistamient == pick) ?
  GestureDetector(
    onTap: () {
      hacer.queReenv(pick);
    },
    child: Container(
      padding: EdgeInsets.all(sw(0.01, context)),
      decoration: BoxDecoration(
        color: miTheme.primary,
        borderRadius: BorderRadius.circular(sw(0.05, context)),
      ),
      child: Text(
        'Reen',
        style: TextStyle(
          color: miTheme.light,
          fontWeight: FontWeight.bold,
          fontSize: sh(0.012, context)
        ),
      )
    ),
  ) : Container();
}