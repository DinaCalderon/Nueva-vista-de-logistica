
// ignore_for_file: use_build_context_synchronously

// import 'package:contados_logistica/models/lista_model.dart';
import 'package:flutter/material.dart';
import 'package:contados_logistica/pages/transportadoresPages/widgets/boton_basico.dart';
import 'package:contados_logistica/pages/widgets/filtro.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/transportadoresPages/extraPages/lista_productos.dart';
import 'package:contados_logistica/pages/transportadoresPages/widgets/encabezado_transport.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/utils/int_format.dart';

class FacturasPage extends StatefulWidget {
  const FacturasPage({super.key});

  @override
  State<FacturasPage> createState() => _FacturasPageState();
}

class _FacturasPageState extends State<FacturasPage> {

  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        elFiltroDetalles.clear;
        hacer.modifyFiltroDetalles('');
      },
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: cargando ? const Center(child: CircularProgressIndicator(),) :
          Stack(
            children: [
              reenviando ? Center(child: CircularProgressIndicator(
                strokeWidth: sw(0.01, context),
                color: miTheme.white,
              ),) :
              Container(
                margin: EdgeInsets.all(sw(0.02, context)),
                child: Stack(
                  children: [
                    Column(
                      children: [
                        encabezadoTransport('Productos factura ${factActu.split('|')[1]}', context),
                        SizedBox(height: sh(0.075, context),),
                        cargando ? Container() :
                        Expanded(
                          child: listaDeProductos(context),
                        )
                      ],
                    ),
                    cargando ?
                    Container() :
                    hacer.tieneSerk() ?
                    !muestraDetallado ? Container() :
                    Positioned(
                      bottom: sh(0.075, context),
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.all(sw(0.02, context)),
                        width: sw(0.7, context),
                        color: miTheme.primary,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Sin SerkAPP',
                              style: TextStyle(
                                fontSize: sh(0.02, context),
                                fontWeight: FontWeight.bold,
                                color: miTheme.third
                              ),
                            ),
                            Text(
                              '\$${hacer.totalFacturaActualSinSerk(factActu.split('|')[0])}'.formatDecimal(),
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                fontSize: sh(0.03, context),
                                fontWeight: FontWeight.bold,
                                color: miTheme.light
                              ),
                            ),
                          ],
                        ),
                      ),
                    ) : Container(),
                    cargando ? Container() :
                    !hacer.cumpleParaPronto(factActu.split('|')[1]) ? Container() :
                    Positioned(
                      bottom: sw(0.175, context),
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.all(sw(0.02, context)),
                        decoration: BoxDecoration(
                          color: miTheme.primary.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(sw(0.01, context)),
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Con pronto:',
                              style: TextStyle(
                                fontSize: sh(0.015, context),
                                fontWeight: FontWeight.bold,
                                color: miTheme.third
                              ),
                            ),
                            SizedBox(
                              width: sw(0.5, context),
                              child: Text(
                                '\$${hacer.totalFacturaActuConPronto(factActu.split('|')[0])}'.formatDecimal(),
                                textAlign: TextAlign.end,
                                style: TextStyle(
                                  fontSize: sh(0.025, context),
                                  fontWeight: FontWeight.bold,
                                  color: miTheme.light
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    cargando ? Container() :
                    Positioned(
                      bottom: sw(0.02, context),
                      right: 0,
                      child:
                      preguntaCredito ? Container(
                        padding: EdgeInsets.all(sw(0.02, context)),
                        width: sw(0.7, context),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(sw(0.02, context)),
                          color: miTheme.primary
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Se recauda?',
                              style: TextStyle(
                                fontSize: sh(0.02, context),
                                fontWeight: FontWeight.bold,
                                color: miTheme.third
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                hacer
                                ..procesoCobrar(true, context)
                                ..esProntoPago(hacer.estaFactura().docEntry!, true)
                                ..esCredito(hacer.estaFactura().docEntry!, false)
                                ..solicitaSiCredito(false)
                                ;
                              },
                              child: botonBasico('Si', context)
                            ),
                            GestureDetector(
                              onTap: () {
                                hacer
                                ..procesoCobrar(true, context)
                                ..esProntoPago(hacer.estaFactura().docEntry!, false)
                                ..esCredito(hacer.estaFactura().docEntry!, true)
                                ..solicitaSiCredito(false)
                                ;
                              },
                              child: botonBasico('No', context)
                            ),
                            GestureDetector(
                              onTap: () => hacer.solicitaSiCredito(false),
                              child: Icon(
                                Icons.cancel,
                                color: miTheme.third,
                                size: sw(0.075, context),
                              )
                            ),
                          ],
                        ),
                      ) :
                      GestureDetector(
                        onTap: () {
                          print('+++ ay');
                          hacer.cambiar(true);
                          final laF = hacer.estaFactura();
                          FocusNode().unfocus();
                          var unaRta = false;

                          if (laF.detalle!.every((e) => e.quantity == '0') || laF.groupNum == '11') {
                            unaRta = true;
                            if (laF.groupNum != '11') {
                              hacer
                              ..esProntoPago(laF.docEntry!, false)
                              ..esCredito(laF.docEntry!, true)
                              ;
                            }
                          }
                          hacer.procesoCobrar(unaRta, context);
                        },
                        child: Container(
                          padding: EdgeInsets.all(sw(0.02, context)),
                          decoration: BoxDecoration(
                            color: miTheme.primary,
                            borderRadius: BorderRadius.circular(sw(0.01, context)),
                            boxShadow: [
                              BoxShadow(
                                color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              )
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.arrow_right_outlined,
                                color: miTheme.light,
                                size: sw(0.075, context),
                              ),
                              Text(
                                'Cobrar:',
                                style: TextStyle(
                                  fontSize: sh(0.02, context),
                                  fontWeight: FontWeight.bold,
                                  color: miTheme.third
                                ),
                              ),
                              SizedBox(
                                width: sw(0.5, context),
                                child: Text(
                                  '\$${hacer.totalFacturaActual(factActu.split('|')[0])}'.formatDecimal(),
                                  textAlign: TextAlign.end,
                                  style: TextStyle(
                                    fontSize: sh(0.03, context),
                                    fontWeight: FontWeight.bold,
                                    color: miTheme.light
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ),
                  ]
                ),
              ),
              Positioned(
                top: sh(0.115, context),
                right: sw(0.02, context),
                child: GestureDetector(
                  onTap: () => hacer.enCeros(),
                  child: Icon(
                    todoCero() ? Icons.cleaning_services_outlined : Icons.cleaning_services,
                    color: miTheme.secundary,
                    size: sw(0.075, context),
                  )
                ),
              ),
              Positioned(
                top: sh(0.065, context),
                right: sw(0.02, context),
                child: filtroDetalles(context)
              ),
              !hacer.tieneSerk() ? Container() :
              Positioned(
                top: sh(0.075, context),
                left: sw(0.02, context),
                child: GestureDetector(
                  onTap: () {
                    hacer.cambiaMuestraDetallado(!muestraDetallado);
                  },
                  child: Column(
                    children: [
                      Icon(muestraDetallado ? Icons.remove_red_eye : Icons.remove_red_eye_outlined),
                      Text(
                        'Detalle',
                        style: TextStyle(fontSize: sh(0.01, context)),
                      )
                    ],
                  ),
                ),
              ),
              !(hayReen && hacer.estaFactura().esBase! &&
              hacer.estaFactura().detalle!.every((e) => e.quantity == '0'))
              ? Container() :
              Positioned(
                bottom: sw(0.03, context) ,
                left: sw(0.02, context),
                child: GestureDetector(
                  onTap: () {hacer.cambiaReenvia(true);},
                  child: Container(
                    padding: EdgeInsets.all(sw(0.02, context)),
                    decoration: BoxDecoration(
                      color: miTheme.primary,
                      borderRadius: BorderRadius.circular(50)
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.settings_backup_restore_rounded,
                          color: miTheme.white,
                        ),
                        Text(
                          'Reenvío',
                          style: TextStyle(
                            fontSize: sh(0.01, context),
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ),
              !reenviando ? Container() :
              Container(
                width: sw(1, context),
                height: sh(1, context),
                color: miTheme.white.withAlpha(200),
                child: Center(
                  child: Container(
                    width: sw(0.8, context),
                    height: sh(0.2, context),
                    padding: EdgeInsets.all(sh(0.02, context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(sw(0.02, context)),
                      color: miTheme.primary.withAlpha(50)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Realmente desea marcar esta factura como reenvío?',
                          style: TextStyle(
                            fontSize: sh(0.02, context),
                            fontWeight: FontWeight.bold
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            GestureDetector(
                              onTap: () {
                                hacer.cambiaReenvia(false);
                              },
                              child: botonBasico('No', context),
                            ),
                            SizedBox(width: sw(0.05, context),),
                            GestureDetector(
                              onTap: () async {
                                hacer
                                ..cambiar(true)
                                ..quitarFactura(true, esteEntry).whenComplete((){
                                  Navigator.of(context).pop();
                                });
                              },
                              child: botonBasico(' Si ', context),
                            ),
                          ],
                        ),
                      ],
                    )
                  )
                ),
              )
            ]
          ),
        )
      ),
    );
  }
}

bool todoCero() => productosActual.every((e) => e.quantity == '0');