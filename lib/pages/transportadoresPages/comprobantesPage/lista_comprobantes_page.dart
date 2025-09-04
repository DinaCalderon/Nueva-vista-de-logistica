import 'dart:async';

import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/functions/sync_pickings.dart';
import 'package:contados_logistica/pages/transportadoresPages/comprobantesPage/widgets/formulario_voucher.dart';
import 'package:contados_logistica/pages/transportadoresPages/comprobantesPage/widgets/vista_principal_vouch.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/int_format.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListaComprobantesPage extends StatelessWidget {
  const ListaComprobantesPage({super.key});

  @override
  Widget build(BuildContext context) {
    Provider.of<PickingsProvider>(context, listen: true);
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (a,b){
        if (a) {
          if (pendientes) {
            hacer.setVouPendientes(false);
          }
        }
      },
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: Padding(
            padding: EdgeInsets.all(sw(0.02, context)),
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          'assets/imgs/logo.png',
                          height: sh(0.05, context),
                          fit: BoxFit.fitHeight,
                        ),
                        Text(
                          '${
                            tempVoucher.original != null ?
                            'Actualizando ' :
                            agregandoVouch ?
                            'Agregando ': ''
                          }Comprobante${
                            agregandoVouch ? '' : 's'
                          }${
                            agregandoVouch ? '' : 
                            pendientes ? ' Pendientes' : ''
                          }',
                          style: TextStyle(
                            fontSize: sh(0.02, context),
                            fontWeight: FontWeight.bold,
                            color: miTheme.secundary
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            void salgo() {
                              if (agregandoVouch) {
                                hacer.cierroAgregarVouch();
                              } else {
                                Navigator.of(context).pop();
                              }
                            }
                            if(!cargando) {
                              salgo();
                            }
                          },
                          onLongPress: () {
                            if (agregandoVouch) {
                              hacer.cierroAgregarVouch();
                            } else {
                              Navigator.of(context).pop();
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(sw(0.01, context)),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: miTheme.secundary,
                              boxShadow: [
                                BoxShadow(
                                  color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                )
                              ]
                            ),
                            child: Icon(
                              agregandoVouch ?
                              Icons.cancel_outlined :
                              Icons.reply_sharp, 
                              color: miTheme.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: sh(0.05, context),),
                    Expanded(
                      child: agregandoVouch ? FormularioVoucher() :
                      VistaPrincipalVouch(),
                    ),
                  ],
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: cargando ? (){} : (){
                      hacer.cambiar(true);
                      final esCash = tempVoucher.banco == 'Efectivo';
                      final esNota = tempVoucher.banco == 'Nota Crédito';
      
                      bool reviso() {
                        if (esCash) {
                          return !['', null].contains(tempVoucher.valor);
                        } else if (esNota) {
                          return
                          !['', null].contains(tempVoucher.valor)  &&
                          !['', null].contains(tempVoucher.numero) &&
                          !['', null].contains(tempVoucher.banco)  &&
                          !['', null].contains(tempVoucher.fecha);
                        } else {
                          return
                          !['', null].contains(tempVoucher.valor)  &&
                          !['', null].contains(tempVoucher.imagen) &&
                          !['', null].contains(tempVoucher.numero) &&
                          !['', null].contains(tempVoucher.banco)  &&
                          !['', null].contains(tempVoucher.fecha);
                        }
                      }

                      bool cuento() {
                        return !(
                          (
                            int.parse(tempVoucher.valor!) +
                            hacer.cuentaVouch(tempVoucher.banco == 'Efectivo' ? hacer.fechaFinalExtendida() : tempVoucher.numero!)
                          ) <= ((pendientes ? hacer.totalVouchPendientes() : int.parse(hacer.totalPriceFact())) + (
                            tempVoucher.original != null ? int.parse(estosComprobantes.firstWhere((e) => e.original == tempVoucher.original).valor!) : 0
                          ))
                        );
                      }

                      void procesoNota() {

                        if (tempVoucher.original != null) {
                          if (cuento()) {
                            mostrarAlerta('El valor supera lo requerido', context);
                            hacer.cambiar(false);
                          } else {
                            basicAlert(context, 'Atención', 'quiere actualizar el comprobante?', (){
                              if (tempVoucher.banco == 'Nota Crédito') {
                                hacer.actualizaDataVouch('numero', 'NC${tempVoucher.numero}');
                              }
                              hacer
                              ..actualizaDataVouch('imagen', urlCash)
                              ..updateVouch()
                              ..cambiar(false)
                              ;
                            });
                          }
                        } else {
                          if (cuento()) {
                            mostrarAlerta('El valor supera lo requerido', context);
                            hacer.cambiar(false);
                          } else {
                            basicAlert(context, 'Atención', 'quiere guardar el comprobante?', (){
                              hacer
                              ..actualizaDataVouch('imagen', urlCash)
                              ..actualizaDataVouch('fecha', hacer.fechaFinal(false))
                              ..guardoVouch()
                              ..cambiar(false)
                              ;
                            });
                          }
                        }
                      } 
      
                      void procesoCash() {
                        if (tempVoucher.original != null) {
                          if (!hacer.cuentaCash(tempVoucher.valor!, tempVoucher.original!)) {
                            mostrarAlerta('Supera el monto en efectivo permitido', context);
                            hacer.cambiar(false);
                          } else if (cuento()) {
                            if (!hacer.comparoVouch()) {
                              mostrarAlerta('El valor supera lo requerido', context);
                              hacer.cambiar(false);
                            } else {
                              hacer.cambiar(false);
                              hacer.cierroAgregarVouch();
                            }
                          } else {
                            basicAlert(context, 'Atención', 'quiere actualizar el comprobante?', (){
                              hacer
                              ..actualizaDataVouch('imagen', urlCash)
                              ..actualizaDataVouch('numero', hacer.fechaFinalExtendida())
                              ..updateVouch()
                              ..cambiar(false)
                              ;
                            });
                          }
                        } else {
                          if (!hacer.cuentaCash(tempVoucher.valor!, '')) {
                            mostrarAlerta('Supera el monto en efectivo permitido', context);
                            hacer.cambiar(false);
                          } else if (cuento()) {
                            mostrarAlerta('El valor supera lo requerido', context);
                            hacer.cambiar(false);
                          } else {
                            basicAlert(context, 'Atención', 'quiere guardar el comprobante?', (){
                              hacer
                              ..actualizaDataVouch('imagen', urlCash)
                              ..actualizaDataVouch('numero', hacer.fechaFinalExtendida())
                              ..actualizaDataVouch('fecha', hacer.fechaFinal(false))
                              ..guardoVouch()
                              ..cambiar(false)
                              ;
                            });
                          }
                        }
                      }
                      
                      void procesoNormal() {
      
                        void procesoImagen(bool guardo) async {
      
                          void sigo() {
                            if (guardo) {
                              hacer.guardoVouch();
                            } else {
                              if (!hacer.comparoVouch()) {
                                hacer.updateVouch();                                
                              }
                            }
                            hacer
                            ..cambiar(false)
                            ..cierroAgregarVouch()
                            ;
                          }
                          
                          if (laImage != null) {
                            await guardaImagen(laImage!.path, tempVoucher.picking!, tempVoucher.numero!, 'N').then((v) async {
                              if (await tieneAlgo(v)) {
                                hacer
                                ..actualizaDataVouch('imagen', v)
                                ..eliminarImagen()
                                ;
                                sigo();
                              } else {
                                Timer(const Duration(milliseconds: 300), (){
                                  mostrarAlerta('No se registró la imagen, vuelva a intentarlo', context);
                                });
                                hacer.cambiar(false);
                              }
                            });
                          } else {
                            sigo();
                          }
                          
                        }
      
                        if (tempVoucher.original != null) {
                          if (cuento()) {
                            mostrarAlerta('El valor supera lo requerido', context);
                            hacer.cambiar(false);
                          } else if (tempVoucher.original != tempVoucher.numero) {
                            basicAlert(context, 'Atención', 'quiere actualizar el comprobante?', (){
                              existeComprobante(tempVoucher.numero!, tempVoucher.valor!, tempVoucher.fecha!).then((v) async {
                                if (v == 'success') {
                                  procesoImagen(false);
                                } else {
                                  Timer(const Duration(milliseconds: 300), (){
                                    mostrarAlerta('El número de comprobante ${tempVoucher.numero} ya aparece registrado', context);
                                  });
                                  hacer.cambiar(false);
                                }
                              });
                            });
                          } else {
                            if (!hacer.comparoVouch()) {
                              basicAlert(context, 'Atención', 'quiere actualizar el comprobante?', (){
                                procesoImagen(false);
                              });                              
                            } else {
                              hacer
                              ..cambiar(false)
                              ..cierroAgregarVouch()
                              ;
                            }
                          }
                        } else {
                          if (cuento()) {
                            mostrarAlerta('El valor supera lo requerido', context);
                            hacer.cambiar(false);
                          } else {
                            basicAlert(context, 'Atención', 'quiere guardar el comprobante?', (){
                              existeComprobante(tempVoucher.numero!, tempVoucher.valor!, tempVoucher.fecha!).then((v) async {
                                if (v == 'success') {
                                  procesoImagen(true);
                                } else if (v == 'existe') {
                                  Timer(const Duration(milliseconds: 300), (){
                                    mostrarAlerta('Número de comprobante ya registrado en la base de datos', context);
                                  });
                                  hacer.cambiar(false);                                
                                } else {
                                  Timer(const Duration(milliseconds: 300), (){
                                    mostrarAlerta('El número de comprobante ${tempVoucher.numero} ya aparece registrado', context);
                                  });
                                  hacer.cambiar(false);
                                }
                              });
                            });
                          }
                        }
                      }

                      final cNum = tempVoucher.numero;

                      if (estosComprobantes.any(
                        (e) => e.numero == (hacer.esNota() ? 'NC$cNum' : cNum) &&
                        e.original != tempVoucher.original
                      )) {
                        mostrarAlerta('Número de comprobante ya registrado', context);
                        hacer.cambiar(false);
                      } else if (agregandoVouch) {
                        if (reviso()) {
                          if (esCash) {
                            procesoCash();
                          } else if (esNota) {
                            procesoNota();
                          } else {
                            procesoNormal();
                          }
                        } else {
                          hacer.cambiar(false);
                          mostrarAlerta('Faltan datos', context);
                        }
                      } else {
                        void procedo() {
                          hacer.quiereAgregarVoucher(null);
                          hacer.guardaDatoVouch('fecha', hacer.fechaFinal(false));
                          hacer.resetDiasAtras();
                          hacer.setDocuNota('');
                          hacer.cambiar(false);
                        }
                        if (pendientes) {
                          if (hacer.totalComprobantes() == 0 && sistemaPendientes == '') {
                            hacer.setVouPendientes(false);
                            Navigator.of(context).pop();
                          } else if (hacer.totalVouchPendientes() - hacer.totalComprobantes() <= 0) {
                            basicAlert(context, 'Atención', 'Monto requerido completo, quiere enviar comprobantes', (){
                              syncVouchers().then((v){
                                Timer(const Duration(milliseconds: 300), (){
                                  if (v == 'success') {
                                    mostrarAlerta('Se enviaron correctamente todos los comprobantes',context);
                                    hacer.limpiarComp();
                                    hacer.cambiar(false);
                                  } else if (v == 'conexión') {
                                    mostrarAlerta('Error de conexión',context);
                                    hacer.cambiar(false);
                                  } else {
                                    mostrarAlerta('Error de envío',context);
                                    hacer.cambiar(false);
                                  }
                                });
                              });
                            });
                          } else {
                            procedo();
                          }
                        } else {
                          if (int.parse(hacer.totalPriceFact()) - hacer.totalComprobantes() <= 0) {
                            mostrarAlerta('Ya se alcanzó el monto requerido', context);
                            hacer.cambiar(false);
                          } else {
                            procedo();
                          }
                        }
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(sw(0.03, context)),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: miTheme.primary
                      ),
                      child: cargando ?
                      CircularProgressIndicator(strokeWidth: 2, color: miTheme.white,) :
                      Column(
                        children: [
                          Icon(
                            agregandoVouch ?
                            Icons.save :
                            tempVoucher.original != null ?
                            Icons.check_circle_outline :
                            Icons.add_circle_outline,
                            color: miTheme.light,
                            size: sw(0.075, context),
                          ),
                          Text(
                            agregandoVouch && tempVoucher.original == null ?
                            'guardar' :
                            tempVoucher.original != null ?
                            'actualizar' :
                            'agregar',
                            style: TextStyle(
                              color: miTheme.light,
                              fontSize: sh(0.01, context),
                              fontWeight: FontWeight.bold
                            ),
                          )
                        ],
                      ),
                    )
                  )
                ),
                cargando ? Container() :
                Positioned(
                  top: sw(0.1, context),
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.all(sw(0.02, context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(sw(0.01, context)),
                      color: miTheme.primary
                    ),
                    child: Row(
                      children: [
                        Text(
                          tempVoucher.original != null ||
                          ((pendientes ? hacer.totalVouchPendientes() : int.parse(hacer.totalPriceFact())) == hacer.totalComprobantes())  ? 'Completo :' :
                          (!pendientes ? int.parse(hacer.totalPriceFact()) : hacer.totalVouchPendientes()) < hacer.totalComprobantes() ? 'Sobran : ' : 'Faltan :',
                          style: TextStyle(
                            color: miTheme.light
                          ),
                        ),
                        SizedBox(
                          width: sw(0.5, context),
                          child: Text(
                            '\$${
                              ((!pendientes ? int.parse(hacer.totalPriceFact()) : hacer.totalVouchPendientes()) - hacer.totalComprobantes()) +
                              (tempVoucher.original != null ? int.parse(tempVoucher.valorAnterior!) : 0)
                            }'.formatDecimal(),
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
                ),
                !verImage ? Container() :
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: sw(1, context),
                    height: sh(1, context),
                    color: miTheme.white.withAlpha(200),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            GestureDetector(
                              onTap: () {
                                hacer.mostrarImagen(false, '');
                              },
                              child: Container(
                                padding: EdgeInsets.all(sw(0.01, context)),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: miTheme.secundary,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    )
                                  ]
                                ),
                                child: Icon(
                                  Icons.cancel_outlined,
                                  color: miTheme.white,
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: sw(0.02, context),),
                        SizedBox(
                          width: sw(0.8, context),
                          child: FadeInImage.assetNetwork(
                            placeholder: 'assets/imgs/loading.gif',
                            image: queImagen,
                            fit: BoxFit.fitWidth,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                !cargando ? Container() :
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: sw(1, context),
                    height: sh(1, context),
                    color: miTheme.white.withAlpha(200),
                  ),
                ),
              ],
            )       
          ),
        ),
      ),
    );
  }
}