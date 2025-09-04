import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/models/detalles_model.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/widgets/circular.dart';

class VistaFacturas extends StatelessWidget {
  const VistaFacturas({super.key});
  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    final List<String>  condu = elConductor.nombre!.split(' ');
    final titu = condu.length > 1 ? '${condu[0]} ${condu[1]}' : condu[0];
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (v, r) {},
      child: SafeArea(
        child: Scaffold(
          backgroundColor: miTheme.white,
          body: Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: sh(0.05, context),
                  left: sw(0.02, context),
                  right: sw(0.02, context),
                  bottom: sw(0.02, context),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Facturas $titu',
                      style: TextStyle(
                        fontSize: sh(0.03, context),
                        fontWeight: FontWeight.bold,
                        color: miTheme.primary
                      ),
                    ),
                    SizedBox(height: sh(0.025, context),),
                    actualizando ? Center(child: cPro(true)) :
                    Expanded(
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: estasFaturas.length,
                        itemBuilder: (context, index) {
                          final fact = estasFaturas[index];
                          return quieroDetas(fact.data!, hacer, context);
                        }
                      )
                    ),
                  ],
                ),
              ),
            ]
          ),
        ),
      ),
    );
  }

  Widget quieroDetas(List<DataDetalle> data, PickingsProvider hacer, context) {
    final factu = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: sh(0.03, context)
    );
    var rta = <Widget>[];
    for (var p = 0 ; p < data.length ; p++) {
      final i = data[p];
      final elTexto = Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Factura ${i.docNum}', style: factu,),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.all(sw(0.02, context)),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: miTheme.primary
              ),
              child: Text(
                'Reenviar',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: miTheme.light
                ),
              ),
            ),
          )
        ],
      );
      rta.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: sh(0.03, context),),
            rta.isEmpty ? elTexto : data[p-1].docNum == i.docNum ? Container() : elTexto,
            SizedBox(height: sh(0.01, context),),
            GestureDetector(
              onTap: () => i.description!.toUpperCase().startsWith('CBO') && combosOnDB.any((e) => e.idCombo == i.itemCode)
              ? hacer.muestraCombos('${i.itemCode!}-${i.docNum}') : null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(i.itemCode!),
                      SizedBox(width: sw(0.02, context),),
                      SizedBox(
                        width: sw(0.7, context),
                        child: Text(
                          i.description!,
                          style: const TextStyle(overflow: TextOverflow.ellipsis),
                        )
                      ),
                    ],
                  ),
                  Text(i.cantdev!),
                ],
              ),
            ),
            !combosFact.contains('${i.itemCode!}-${i.docNum}') ? Container()
            : pideCombo(i.itemCode!, int.parse(i.quantity!), context)
          ],
        )
      );
    }
    return Column(children: rta,);
  }
  
  Widget pideCombo(String combo, int cant, BuildContext context) {
    var rta = <Widget>[Divider(height: sh(0.02, context),color: miTheme.primary,)];
    for (final i in combosOnDB) {
      if (i.idCombo == combo) {
        // for (final item in i.losItems!) {
        //   rta.add(Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //       Row(
        //         mainAxisAlignment: MainAxisAlignment.start,
        //         children: [
        //           SizedBox(width: sw(0.02, context),),
        //           Text(item.code!),
        //           SizedBox(width: sw(0.02, context),),
        //           SizedBox(
        //             width: sw(0.7, context),
        //             child: Text(
        //               item.item!,
        //               style: const TextStyle(overflow: TextOverflow.ellipsis),
        //             )
        //           ),
        //         ],
        //       ),
        //       Text('${(int.parse(item.quantity!)*cant)}'),
        //     ],
        //   ));
        // }
        rta.add(Divider(height: sh(0.02, context),color: miTheme.primary,));
      }
    }
    return Column(children: rta);
  }
}