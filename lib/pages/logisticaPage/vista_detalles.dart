// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/functions/sync_pickings.dart';
import 'package:contados_logistica/pages/logisticaPage/logistica_main_page.dart';
import 'package:contados_logistica/pages/logisticaPage/widgets/asking_why.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/widgets/circular.dart';

class VistaDetalles extends StatelessWidget {
  const VistaDetalles({super.key});
  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    final List<String>  condu = elConductor.nombre!.split(' ');
    final titu = condu.length > 1 ? '${condu[0]} ${condu[1]}' : condu[0];
    
    return SafeArea(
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
                    'Devueltos $titu',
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
                      itemCount: estosDetalles.length,
                      itemBuilder: (context, index) {
                        final deta = estosDetalles[index];
                        return Container(
                          color: index.isOdd ? miTheme.white : miTheme.light,
                          margin: EdgeInsets.only(bottom: sh(index+1 == estosDetalles.length ? 0.2 : 0.02, context)),
                          padding: EdgeInsets.all(sw(0.02, context)),
                          width: sw(0.9, context),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (deta.description!.toUpperCase().startsWith('CBO') && combosOnDB.any((e) => e.idCombo == deta.itemCode)) {
                                    hacer.muestroComboLogistica(deta);
                                  }
                                },
                                child: Text(
                                  deta.description!,
                                  maxLines: 5,
                                  style: TextStyle(
                                    fontSize: sh(0.025, context),
                                    color: miTheme.mid,
                                    fontWeight: FontWeight.bold,
                                    overflow: TextOverflow.ellipsis
                                  ),
                                ),
                              ),
                              SizedBox(height: sh(0.02, context),),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () => hacer.muestraDetas(deta),
                                    child: Text(
                                      deta.itemCode!,
                                      style: TextStyle(
                                        fontSize: sh(0.025, context),
                                        color: miTheme.secundary,
                                        fontWeight: FontWeight.bold
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          if (int.parse(deta.cantdev!) - 1 >= 0) {
                                            hacer.modificaDevoluTmp(deta, false);
                                          }
                                        },
                                        child: Icon(
                                          Icons.remove_circle,
                                          size: sw(0.075, context),
                                          color: (int.parse(deta.cantdev!)-1) < 0 ? miTheme.fourth : miTheme.primary,
                                        ),
                                      ),
                                      SizedBox(
                                        width: sw(0.15, context),
                                        child: Text(
                                          deta.cantdev!,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: sh(0.025, context),
                                            fontWeight: FontWeight.bold,
                                            color: int.parse(deta.cantdev!) < int.parse(deta.limit!) ? miTheme.red : miTheme.primary
                                          ),
                                        )
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          if (int.parse(deta.cantdev!) + 1 <= int.parse(deta.limit!)) {
                                            hacer.modificaDevoluTmp(deta, true);
                                          }
                                        },
                                        child: Icon(
                                          Icons.add_circle,
                                          size: sw(0.075, context),
                                          color: deta.cantdev! == deta.limit! ? miTheme.fourth : miTheme.primary,
                                        ),
                                      ),
                                      SizedBox(width: sw(0.075, context)),
                                      GestureDetector(
                                        onTap: () {
                                          hacer.cambiaEstadoDetalle(deta);
                                          if (deta.cantdev != deta.limit && !deta.razon!) {
                                            hacer.preguntaRazon(deta);
                                          }
                                        },
                                        child: Icon(
                                          deta.estado == '0' ?
                                          Icons.check_box_outline_blank :
                                          Icons.check_box,
                                          color: deta.estado == '0' ?
                                          miTheme.red :
                                          miTheme.green,
                                          size: sw(0.075, context),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              deta.muestra! ? Column(
                                children: estosItems(deta.itemCode!, int.parse(deta.cantdev!), context),
                              ) : Container(),
                              deta.deta! ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: sh(0.02, context),),
                                  Text(
                                    'en estas facturas:',
                                    style: TextStyle(
                                      fontSize: sh(0.015, context),
                                      color: miTheme.secundary
                                    ),
                                  ),
                                  SizedBox(height: sh(0.005, context),),
                                  SizedBox(
                                    child: Text(
                                      deta.docNum!,
                                      maxLines: 5,
                                      style: TextStyle(
                                        fontSize: sh(0.02, context),
                                        overflow: TextOverflow.ellipsis,
                                        color: miTheme.secundary
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: sh(0.02, context),),
                                  Text(
                                    'en estos pick:',
                                    style: TextStyle(
                                      fontSize: sh(0.015, context),
                                      color: miTheme.secundary
                                    ),
                                  ),
                                  SizedBox(height: sh(0.005, context),),
                                  SizedBox(
                                    child: Text(
                                      deta.uHBTCodAlistamient!,
                                      maxLines: 5,
                                      style: TextStyle(
                                        fontSize: sh(0.02, context),
                                        overflow: TextOverflow.ellipsis,
                                        color: miTheme.secundary
                                      ),
                                    ),
                                  ),
                                ],
                              ) : Container(),
                            ],
                          ),
                        );
                      }
                    )
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: sw(0.02, context),
              right: sw(0.02, context),
              child: GestureDetector(
                onTap: () async {
                  
                  hacer.cambiaActu(true);
                  hacer.cambiar(true);
                  
                  if (estosDetalles.every((e) => e.estado == '1')) {
                    hacer.cambiaActu(false);
                    hacer.cambiar(false);
                    await actualizaWhy().then((v) {
                      if (v == 'success' && context.mounted) {
                        for (var i = 0 ; i < elConductor.picks!.length ; i++) {
                          updateEstado(elConductor.picks![i], '2').then((v) {
                            if (v == 'success') {
                              hacer.cambiar(true);
                              if (i+1 == elConductor.picks!.length) {
                                hacer.cambiar(false);
                                hacer.deleteConductor();
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LogisticaMainPage()));
                                hacer.pedirCausa(false);
                                hacer.cambiaActu(false);
                              }
                            } else {
                              mostrarAlerta('Hubo un error al sincronizar', context);
                              hacer.cambiar(false);
                              hacer.cambiaActu(false);
                            }
                          });                        
                        }
                      }
                    });
                  } else {
                    mostrarAlerta('Se requiere comprobar todas las devoluciones', context);
                    hacer.cambiar(false);
                    hacer.cambiaActu(false);
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(sw(0.02, context)),
                  decoration: BoxDecoration(
                    color: miTheme.mGreen,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: miTheme.dGreen.withValues(alpha: 0.5),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ]
                  ),
                  child: Icon(
                    Icons.save_sharp,
                    size: sw(0.05, context),
                    color: miTheme.white,
                  ),
                ),
              ),
            ),
            Positioned(
              left: sw(0.02, context),
              bottom: sw(0.02, context),
              child: GestureDetector(
                onTap: () {
                  hacer.cambiar(false);
                  Navigator.of(context).pop();
                  // volver(hacer, context);
                },
                child: Icon(Icons.arrow_circle_left, size: sw(0.1, context), color: miTheme.fourth,)
              )
            ),
            estosDetalles.any((e) => e.detas! && !e.razon!) ?
            Positioned(
              top: 0,
              right: 0,
              child: preguntaPorQue(hacer, context)
            ) :
              Container(),
          ]
        ),
      ),
    );
  }
  List<Widget> estosItems(String idCombo, int cant, BuildContext context) {
    final combo = combosOnDB.firstWhere((e) => e.idCombo == idCombo).items!;
    var estos = <Widget>[];
    for (final co in combo) {
      final canti = int.parse(co.quantity!) * cant;
      estos.add(Container(
        margin: EdgeInsets.only(
          top: sh(0.01, context),
          bottom: sh(0.01, context)
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: sw(0.15, context),
              child: Text(co.code!),
            ),
            SizedBox(
              width: sw(0.5, context),
              child: Text(co.item!),
            ),
            SizedBox(
              width: sw(0.1, context),
              child: Text('$canti'),
            ),
          ],
        ),
      ));
    }
    return estos;
  }
}