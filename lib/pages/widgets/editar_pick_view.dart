// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:contados_logistica/functions/conectar_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/models/detas_edit.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/widgets/circular.dart';

class EditarPickView extends StatelessWidget {
  const EditarPickView({super.key});

  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              preguntaReen || cargando ? Center(child: cPro(false)) :
              Padding(
                padding: EdgeInsets.all(sw(0.02, context)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (estaFactu != '') {
                              if (hacer.noTieneDiferencias(estaFactu.split('|').last)) {
                                hacer.setFactu('');
                                hacer.estoyFiltrandoDetas('');
                                hacer.estoyFiltrando('');
                              }
                            } else if (hacer.buscaDiferencias()) {
                              hacer.cambiar(true);
                            } else {
                              Navigator.of(context).pop();
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(sw(0.02, context)),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: miTheme.primary
                            ),
                            child: Icon(
                              Icons.arrow_back,
                              color: miTheme.white,
                            )
                          ),
                        ),
                        piensaFiltrar ? 
                        Row(
                          children: [
                            SizedBox(
                              width: sw(0.7, context),
                              child: TextField(
                                controller: filtraControl,
                                focusNode: filtraNode,
                                autofocus: true,
                                decoration: InputDecoration(
                                  labelText: estaFactu == '' ? '# Documento o # Factura' : 'Código del Producto',
                                  labelStyle: TextStyle(color: miTheme.primary),
                                ),
                                onChanged: ((v) {
                                  if (estaFactu != '') {
                                    hacer.estoyFiltrandoDetas(v);
                                  } else {
                                    hacer.estoyFiltrando(v);
                                  }
                                }),
                              ),
                            ),
                            botonFiltrar(false, hacer, context)
                          ],
                        ) :
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Editando ${pickEditar.sistema == 'BASE' ? 'Cargue' : 'Picking'} ${pickEditar.uHBTCodAlistamient}',
                              style: TextStyle(
                                fontSize: sh(0.022, context),
                                fontWeight: FontWeight.bold
                              ),
                            ),
                            botonFiltrar(true, hacer, context)
                          ],
                        ),
                      ],
                    ),
                    estaFactu != ''
                    ? Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                hacer
                                ..setFactu('')
                                ..quieroFiltrar(false)
                                ..muestraNom(null)
                                ..estoyFiltrando('')
                                ;
                              },
                              child: Container(
                                height: sh(0.05, context),
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '← Fac. ${estaFactu.split('|').first}${hacer.fueEntregada(estaFactu.split('|').last) ? ' - Entregada' : ''}',
                                  style: TextStyle(
                                    fontSize: sh(0.025, context),
                                    fontWeight: FontWeight.bold,
                                    color: miTheme.primary.withAlpha(200)
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => hacer.setDetasEditar(estaFactu.split('|').last),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: miTheme.primary
                                ),
                                padding: EdgeInsets.all(sw(0.01, context)),
                                child: Icon(
                                   hacer.esTodoCeroEditar(estaFactu.split('|').last) ? Icons.cleaning_services : Icons.cleaning_services_outlined,
                                  color: miTheme.white,
                                )
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: double.infinity,
                          height: sh(0.75, context),
                          padding: EdgeInsets.symmetric(horizontal: sw(0.02, context)),
                          child: Stack(
                            children: [
                              ListView.builder(
                                itemCount: detasEditarCopy.where((e) => e.docEntry == estaFactu.split('|').last).length,
                                itemBuilder: ((context,index){
                                  final deta = detasEditarCopy.where((e) => e.docEntry == estaFactu.split('|').last).toList()[index];
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: sh(0.02, context)),
                                    child: GestureDetector(
                                      onTap: () {
                                        hacer.muestraNom(deta.itemCode!);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(horizontal: sw(0.02, context)),
                                        color: miTheme.primary.withAlpha(index.isOdd ? 15 : 0),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                SizedBox(
                                                  width: sw(0.45, context),
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        deta.itemCode!,
                                                        style: TextStyle(
                                                          color: hacer.esElOriginal(deta.itemCode!, deta.docEntry!) ? 
                                                          Colors.black : Colors.orange.shade700,
                                                          fontSize: sh(0.025, context),
                                                          fontWeight: FontWeight.bold
                                                        ),
                                                      ),
                                                      Transform.flip(
                                                        flipY: queNoms.contains(deta.itemCode),
                                                        child: const Icon(Icons.arrow_drop_up),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                asignaEditDeta == deta.itemCode ?
                                                Container(
                                                  width: sw(0.2, context),
                                                  alignment: Alignment.center,
                                                  child: GestureDetector(
                                                    onTap: (){
                                                      if (asignaControl.value.text != '') {
                                                        hacer.setCantsCorregir(int.parse(asignaControl.value.text), deta.itemCode!);
                                                      }
                                                      hacer.preparaEditarCant('');
                                                    },
                                                    child: Icon(
                                                      Icons.check_circle,
                                                      color: miTheme.primary.withAlpha(100),
                                                      size: sh(0.04, context),
                                                    ),
                                                  ),
                                                ) :
                                                botonesCantidad(deta, context, hacer),
                                                Container(
                                                  width: sw(0.15, context),
                                                  alignment: Alignment.centerRight,
                                                  child: asignaEditDeta == deta.itemCode ?
                                                  TextField(
                                                    controller: asignaControl,
                                                    focusNode: asignaNode,
                                                    autofocus: true,
                                                    textAlign: TextAlign.center,
                                                    keyboardType: TextInputType.number,
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                                                      FilteringTextInputFormatter.deny(RegExp('[a-zA-Z]')),
                                                      FilteringTextInputFormatter.deny(RegExp('[\\-.,?¿!¡+*~¨`´=¬|°_ &%\$#(){[:;]}]'))
                                                    ],
                                                    onEditingComplete: () {
                                                      if (asignaControl.value.text != '') {
                                                        hacer.setCantsCorregir(int.parse(asignaControl.value.text), deta.itemCode!);
                                                      }
                                                      hacer.preparaEditarCant('');
                                                    },
                                                    decoration: InputDecoration(
                                                      hintText: deta.total
                                                    ),
                                                  ) :
                                                  GestureDetector(
                                                    onTap: (){
                                                      hacer.preparaEditarCant(deta.itemCode!);
                                                    },
                                                    child: Text(
                                                      deta.total!,
                                                      style: TextStyle(
                                                        fontSize: sh(0.025, context)
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            !queNoms.contains(deta.itemCode) ? Container() :
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: sw(0.02, context),
                                                ),
                                                SizedBox(
                                                  width: sw(0.85, context),
                                                  child: Text(
                                                    deta.description!,
                                                    style: TextStyle(
                                                      fontSize: sh(0.018, context)
                                                    ),
                                                  )
                                                ),
                                              ],
                                            ),
                                            deta.cantdev == '0' ? Container() :
                                            Container(
                                              width: double.infinity,
                                              alignment: Alignment.centerRight,
                                              child: Text(
                                                'Dev. ${deta.cantdev}',
                                                style: TextStyle(
                                                  color: miTheme.red
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                })
                              ),
                            ],
                          ),
                        )
                      ],
                    )
                    : Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: sh(reensEditar.isNotEmpty ? 0.6 : 0.8, context),
                          child: ListView.builder(
                            itemCount: factusEditarCopy.length,
                            padding: EdgeInsets.only(
                              top: sh(0.05, context),
                              bottom: sh(0.1, context)
                            ),
                            itemBuilder: (context, index) {
                              final factu = factusEditarCopy[index];
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: sh(0.01, context)
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    hacer
                                    ..setFactu('${factu.docNum!}|${factu.docEntry}')
                                    ..quieroFiltrar(false)
                                    ..estoyFiltrandoDetas('')
                                    ;
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: sw(0.02, context)),
                                    color: miTheme.primary.withAlpha(index.isEven ? 25 : 0),
                                    child: Stack(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: sw(0.4, context),
                                              child: Text(
                                                factu.cardCode!,
                                                style: TextStyle(
                                                  fontSize: sh(0.017, context),
                                                  fontWeight: FontWeight.bold
                                                ),
                                              ),
                                            ),
                                            Transform.flip(
                                              flipX: !hacer.fueEntregada(factu.docEntry!),
                                              child: Icon(
                                                Icons.local_shipping_rounded,
                                                color: hacer.fueEntregada(factu.docEntry!) ? miTheme.primary.withAlpha(150) : miTheme.red.withAlpha(150),
                                              )
                                            ),
                                            SizedBox(
                                              width: sw(0.35, context),
                                              child: Text(
                                                'Fac. ${factu.docNum!}',
                                                style: TextStyle(
                                                  fontSize: sh(0.017, context),
                                                  fontWeight: FontWeight.bold,
                                                  decoration: TextDecoration.combine([
                                                    hacer.noTieneDiferencias(factu.docEntry!)
                                                    ? TextDecoration.none : TextDecoration.underline,
                                                  ]),
                                                  color: hacer.tieneDevs(factu.docEntry!) ? Colors.orange :
                                                  hacer.noTieneDiferencias(factu.docEntry!) ? Colors.black : Colors.blue.shade700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Positioned(
                                          right: 0,
                                          top: 0,
                                          child: GestureDetector(
                                            onTap: () => hacer.cambiaPreguntaReenv(true, '${factu.docNum!}|${factu.docEntry!}', false),
                                            child: Icon(
                                              Icons.refresh_outlined,
                                              size: sh(0.018, context),
                                              color: factu.agregada! ? miTheme.dGreen : Colors.black,
                                            ),
                                          )
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          )
                        ),
                        reensEditar.isEmpty ? Container() :
                        Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(bottom: sh(0.02, context)),
                              child: Text(
                                'Reenvíos',
                                style: TextStyle(
                                  fontSize: sh(0.02, context)
                                ),
                              ),
                            ),
                            SizedBox(
                              height: sh(0.17, context),
                              child: ListView.builder(
                                itemCount: reensEditar.length,
                                itemBuilder: ((context, index) {
                                  final reen = reensEditar[index];
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: sh(0.02, context)),
                                    child: Stack(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: sw(0.4, context),
                                              child: Text(
                                                reen.cardCode!,
                                                style: TextStyle(
                                                  fontSize: sh(0.018, context),
                                                  fontWeight: FontWeight.bold
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: sw(0.35, context),
                                              child: Text(
                                                'Fac. ${reen.docNum!}',
                                                style: TextStyle(
                                                  fontSize: sh(0.018, context),
                                                  fontWeight: FontWeight.bold
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Positioned(
                                          right: 0,
                                          top: 0,
                                          child: GestureDetector(
                                            onTap: () => hacer.cambiaPreguntaReenv(true, '${reen.docNum!}|${reen.docEntry!}', true),
                                            child: Icon(
                                              Icons.refresh_outlined,
                                              size: sh(0.018, context),
                                              color: reen.agregada! ? miTheme.dGreen : Colors.black,
                                            ),
                                          )
                                        )
                                      ],
                                    ),
                                  );
                                })
                              ),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
              detasEditar.any((e) => e.total != e.origin) ||
              factusEditar.any((e) => e.agregada!) ||
              reensEditar.any((e) => e.agregada!) ? estaFactu != '' ? Container() :
              Positioned(
                bottom: sh(0.02, context),
                right:  sw(0.02, context),
                child:  GestureDetector(
                  onTap: (){
                    hacer
                    ..cambiar(true)
                    ..piensaSalir(true)
                    ;
                  },
                  child: Container(
                    padding: EdgeInsets.all(sw(0.02, context),),
                    decoration: BoxDecoration(
                      color: miTheme.primary,
                      borderRadius: BorderRadius.circular(50)
                    ),
                    child: Icon(
                      Icons.save,
                      color: miTheme.white,
                      size: sh(0.04, context),
                    ),
                  ),
                )
              ) : Container(),
              !preguntaReen ? Container() :
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  height: sh(1, context),
                  width: sw(1, context),
                  color: Colors.white.withAlpha(220),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          regresaReen ? '¿Realmente quiere retornar la factura ${cualReen.split('|')[0]} al ${pickEditar.sistema == 'BASE' ? 'Cargue' : 'Picking'}?' :
                          '¿Realmente quiere marcar la factura ${cualReen.split('|')[0]} para reenvío?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: sh(0.03, context)
                          ),
                        ),
                        SizedBox(height: sh(0.03, context)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            siNoBoton('No', () => hacer.cambiaPreguntaReenv(false, '', false), context),
                            siNoBoton('Si', (){
                              hacer.reenviarFactura();
                            }, context)
                          ],
                        )
                      ],
                    ),
                  ),
                )
              ),
              !cargando ? Container() :
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  height: sh(1, context),
                  width: sw(1, context),
                  color: Colors.white.withAlpha(220),
                  child: Center(
                    child: estoyEnviando ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        cPro(true),
                        SizedBox(height: sh(0.03, context)),
                        Text(
                          'Procesando$queEnvio…',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: sh(0.03, context)
                          ),
                        ),
                      ],
                    ) : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          preguntaSale ? 'Está intentando guardar los cambios. ¿Realmente quiere hacerlo?' :
                          'Si sale de esta vista, no se guardarán los cambios. ¿Realmente quiere hacerlo?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: sh(0.03, context)
                          ),
                        ),
                        SizedBox(height: sh(0.03, context)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            siNoBoton('No', () {
                              hacer
                              ..cambiar(false)
                              ..piensaSalir(false)
                              ;
                            }, context),
                            siNoBoton(
                              'Si', (){
                                if (preguntaSale) {
                                  hacer
                                  ..piensaEnviar(true)
                                  ..queEnvia(' información')
                                  ;
                                  eliminarPick(context);
                                } else {
                                  salgoYa(context);
                                }
                              }, context
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                )
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> procesoActualizar() async {
          
    final url  = Uri.parse('$urlApi${'actualizar-pick'}');

    try {
      await http.post(
        url,
        body: {"picking" : pickEditar.uHBTCodAlistamient}
      ).then((v){

      });
      
    } catch (e) {
      // ignore: avoid_print
      print('$e');
    }
  }

  Future<String> eliminarPick(BuildContext context) async {

    var mensaje = '';
      
    final url  = Uri.parse('$urlApi${'eliminar-picks'}');

    try {
      await http.post(
        url,
        body: jsonEncode({'picking' : pickEditar.uHBTCodAlistamient}),
        headers: {
          "Content-Type"  : "application/json",
          "Accept"        : "application/json",
          "Authorization" : "Bearer ${boxUser.get('token')}",
        }
      ).then((v){
        v.bodyBytes;
        final rta = json.decode(utf8.decode(v.bodyBytes));
        if (status.contains(v.statusCode)) {
          PickingsProvider().queEnvia(' Cabecera');
          // print('+++ voy aquí 1.1 ${rta['status']}');
          enviarPickingEditado(context);
          mensaje = rta['status'];
        } else {
          // print('+++ voy aquí 1.2 ${rta['status']}');
          retrocedo();
          mensaje = rta['message'];
        }
      });
    } catch (e) {
      mensaje = 'Error';
    }
    return mensaje;
  }

  Future<String> enviarPickingEditado(BuildContext context) async {
    var mensaje = '';
    List<Map<String,String>> cabeceras = [];
    Map<String,dynamic> listCabeceras;
    final esBase = pickEditar.sistema == 'BASE';
      
    final url  = Uri.parse('$urlApi${!esBase ? 'CargarCabecera' : 'CargarCabeceraBase'}');
    
    for (final i in factusEditar) {
      cabeceras.add({
        'U_HBT_CodAlistamient' : i.uHBTCodAlistamient!,
        'U_HBT_PLaca'          : infoUsuario.user!.placa!,
        'Cant_Facturas'        : '${factusEditar.length}',
        'Valor_Inicial'        : '${PickingsProvider().totalIniEditar()}',
        'ValorDevuelto'        : '${PickingsProvider().totalDevEditar()}',
        'Sede'                 : pickEditar.sede!,
        'Conductor'            : infoUsuario.user!.name!,
        'TotalPrice'           : '${PickingsProvider().totalEditar()}',
        'Project'              : i.project!,
        'id_user'              : '${infoUsuario.user!.id}',
        'DocEntry'             : i.docEntry!,
        'DocNum'               : i.docNum!,
        'Comments'             : i.comments??'Ninguno',
        'ValorInicialfact'     : '${PickingsProvider().totalIniFactuEditar(i.docEntry!)}',
        'ValorDevueltofact'    : '${PickingsProvider().totalDevFactuEditar(i.docEntry!)}',
        'TotalPricefact'       : '${PickingsProvider().totalFactuEditar(i.docEntry!)}',
        'DiscPrcnt'            : i.discPrcnt!,
        'DocType'              : i.docType!,
        'CardCode'             : i.cardCode!,
        'NumAtCard'            : i.numAtCard!,
        'SlpCode'              : i.slpCode!,
        'Series'               : i.series!,
        'TotalCredito'         : esBase ? '${PickingsProvider().totalCreditoEditar()}' : '0',
        'TotalDescuentos'      : esBase ? '${PickingsProvider().totalDescuentosEditar()}' : '0',
        'Sistema'              : esBase ? 'BASE' : 'TAT',
        'prontoPago'           : esBase ? '${i.prontoPago}' : '0',
        'decuentoProntoPago'   : esBase ? i.prontoPago == 1 ? '${PickingsProvider().totalDescuFactuEditar(i.docEntry!)}' : '0.00' : '0.00',
        'creditoFactura'       : esBase ? i.creditoFactura != '0.00' ? '${PickingsProvider().totalCrediFactuEditar(i.docEntry!)}' : '0.00' : '0.00',
        'groupNum'             : esBase ? i.groupNum! : '11',
        'sistemaFactura'       : esBase ? '${i.sistemaFactura}' : '0',
      });
    }

    listCabeceras = {
      'cabecera': cabeceras,
    };
      
    try {
      await http.post(
        url,
        body: jsonEncode(listCabeceras),
        headers: {
          "Content-Type"  : "application/json",
          "Accept"        : "application/json",
          "Authorization" : "Bearer ${boxUser.get('token')}",
        }
      ).then((v){
        v.bodyBytes;
        final rta = json.decode(utf8.decode(v.bodyBytes));
        if (status.contains(v.statusCode)) {
          PickingsProvider().queEnvia(' Detalles');
          // print('+++ voy aquí 2.1 ${rta['status']}');
          mensaje = rta['status'];
          enviarDetasEditados(context);
        } else {
          // print('+++ voy aquí 2.2 ${rta['status']}');
          retrocedo();
          mensaje = rta['message'];
        }
      });
      
    } catch (e) {
      mensaje = 'Error';
    }
    return mensaje;
  }

  Future<String> enviarDetasEditados(BuildContext context) async {
    var mensaje = '';
    List<Map<String,String>> detalles  = [];
    Map<String,dynamic> listDetalles;

    for (final i in detasEditar) {
      detalles.add({
        'DocEntry'    : '${i.docEntry}',
        'ItemCode'    : '${i.itemCode}',
        'Quantity'    : '${i.quantity}',
        'Devuelto'    : '${i.cantdev}',
        'Total'       : '${i.total}',
        'Comments'    : '${i.comentarioRuta}',
        'Description' : '${i.description}',
        'Picking'     : '${i.uHBTCodAlistamient}',
        'Price'       : '${i.price}',
        'DiscPrcnt'   : '${i.discPrcnt}',
        'WhsCode'     : '${i.whsCode}',
        'SlpCode'     : '${i.slpCode}',
        'OcrCode'     : '${i.ocrCode}',
        'BaseLine'    : '${i.baseLine}',
        'TaxCode'     : '${i.taxCode}'
      });
    }

    listDetalles = {
      'detalle': detalles
    }; 
    
    final url = Uri.parse('${urlApi}CargarDetalle2');
    try {
      await http.post(
        url,
        body: jsonEncode(listDetalles),
        headers: {
          "Content-Type"  : "application/json",
          "Accept"        : "application/json",
          "Authorization" : "Bearer ${boxUser.get('token')}",
        }
      ).then((v){
        final rta = json.decode(utf8.decode(v.bodyBytes));
        if (status.contains(v.statusCode)) {
          mensaje = rta['status'];
          if (reensEditar.isNotEmpty) {
            // print('+++ voy aquí 3.1 ${rta['status']}');
            PickingsProvider().queEnvia(' Reenvíos');
            enviarReenEdit(context);
          } else if (vouchEditar.isNotEmpty){
            // print('+++ voy aquí 3.2 ${rta['status']}');
            PickingsProvider().queEnvia(' Comprobantes');
            syncVouchersEditar(context);
          } else {
            // print('+++ voy aquí 3.3 ${rta['status']}');
            salgoYa(context);
          }
        } else {
          // print('+++ voy aquí 3.4 ${rta['status']}');
          retrocedo();
          mensaje = rta['message'];
        }
      });
    } catch (e) {
      mensaje = 'Error';
    }
    return mensaje;
  }

  Future<String> enviarReenEdit(BuildContext context) async {
    var mensaje = '';
    
    List<Map<String,String>> cabeceras = [];
    Map<String,dynamic> listCabeceras;

    final url  = Uri.parse('${urlApi}CargarCabeceraRee');

    for (final i in reensEditar) {
      cabeceras.add({
        'U_HBT_CodAlistamient' : i.uHBTCodAlistamient!,
        'U_HBT_PLaca'          : infoUsuario.user!.placa!,
        'Cant_Facturas'        : '${reensEditar.length}',
        'Valor_Inicial'        : '0',
        'ValorDevuelto'        : '0',
        'Sede'                 : infoUsuario.user!.sede??'BUC',
        'Conductor'            : infoUsuario.user!.name!,
        'TotalPrice'           : '0',
        'DocEntry'             : i.docEntry!,
        'DocNum'               : i.docNum!,
        'Comments'             : 'Reenvío factura ${i.docNum}',
        'ValorInicialfact'     : i.totalPricefact!,
        'ValorDevueltofact'    : '0',
        'TotalPricefact'       : i.totalPricefact!,
        'DiscPrcnt'            : i.discPrcnt!,
        'DocType'              : i.docType!,
        'CardCode'             : i.cardCode!,
        'NumAtCard'            : i.numAtCard!,
        'SlpCode'              : i.slpCode!,
        'Series'               : i.series!,
        'Project'              : i.project!,
        'id_user'              : '${infoUsuario.user!.id}',
      });
    }
    listCabeceras = {
      'cabecera': cabeceras
    };
    
    try {
      await http.post(
        url,
        body: jsonEncode(listCabeceras),
        headers: {
          "Content-Type"  : "application/json",
          "Accept"        : "application/json",
          "Authorization" : "Bearer ${boxUser.get('token')}",
        }
      ).then((v){
        final rta = json.decode(utf8.decode(v.bodyBytes));
        if (status.contains(v.statusCode)) {
          // print('+++ voy aquí 4.1 ${rta['status']}');
          PickingsProvider().queEnvia(' Detalles de Reenvíos');
          mensaje = rta['status'];
          syncDetasReenEdit(context);
        } else {
          // print('+++ voy aquí 4.2 ${rta['status']}');
          retrocedo();
          mensaje = rta['message'];
        }
      });
      
    } catch (e) {
      mensaje = 'Error';
    }
    return mensaje;
  }

  Future<String> syncDetasReenEdit(BuildContext context) async {
    var mensaje = '';
    List<Map<String,String>> detalles  = [];
    Map<String,dynamic> listDetalles;
    
    for (final i in detasReensEditar) {
      detalles.add({
        'DocEntry'    : i.docEntry!,
        'ItemCode'    : i.itemCode!,
        'Quantity'    : i.quantity!,
        'Devuelto'    : '0',
        'Total'       : i.quantity!,
        'Description' : i.description!,
        'Picking'     : i.uHBTCodAlistamient!,
        'Price'       : i.price!,
        'DiscPrcnt'   : i.discPrcnt!,
        'WhsCode'     : i.whsCode!,
        'SlpCode'     : i.slpCode!,
        'OcrCode'     : i.ocrCode!,
        'BaseLine'    : i.baseLine!,
        'TaxCode'     : i.taxCode!
      });
    }
    
    listDetalles = {
      'detalle': detalles
    }; 
    final url = Uri.parse('${urlApi}CargarDetalleRee');
    try {
      await http.post(
        url,
        body: jsonEncode(listDetalles),
        headers: {
          "Content-Type"  : "application/json",
          "Accept"        : "application/json",
          "Authorization" : "Bearer ${boxUser.get('token')}",
        }
      ).then((v){
        final rta = json.decode(utf8.decode(v.bodyBytes));
        if (status.contains(v.statusCode)) {
          mensaje = rta['status'];
          if (vouchEditar.isNotEmpty) {
            // print('+++ voy aquí 5.1 ${rta['status']}');
            PickingsProvider().queEnvia(' Comprobantes');
            syncVouchersEditar(context);
          } else {
            // print('+++ voy aquí 5.2 ${rta['status']}');
            salgoYa(context);
          }
        } else {
          // print('+++ voy aquí 5.3 ${rta['status']}');
          retrocedo();
          mensaje = rta['message'];
        }
      });
    } catch (e) {
      mensaje = 'Error';
    }
    return mensaje;
  }

  Future<String> syncVouchersEditar (BuildContext context) async {
    var mensaje = '';
    List<Map<String,String>> comprobantes = [];
    // Map<String,dynamic> listVouchers;
    
    for (final i in vouchEditar) {
      comprobantes.add({
        'agencia'       : i.agencia!,
        'picking'       : '${i.idPicks}',
        'numero'        : i.numero!,
        'valor'         : i.valor!,
        'banco'         : i.banco!,
        'cuentaBanco'   : i.cuentaBanco!,
        'fecha'         : i.fecha!,
        'imagen'        : i.soporte!,
        'observaciones' : i.observaciones ?? 'Sin obaservaciones'
      });
    }
    
    final url = Uri.parse('${urlApi}guardarComprobante');
    try {
      await http.post(
        url,
        body: jsonEncode({
          'comprobante': comprobantes,
          'pasa' : true
        }),
        headers: {
          "Content-Type"  : "application/json",
          "Accept"        : "application/json",
          "Authorization" : "Bearer ${boxUser.get('token')}",
        }
      ).then((v){

        final rta = json.decode(utf8.decode(v.bodyBytes));
        if (status.contains(v.statusCode)) {
          // print('+++ voy aquí 6.1 ${rta['status']}');
          mensaje = rta['status'];
          salgoYa(context);
        } else {
          // print('+++ voy aquí 6.2 ${rta['status']}');
          retrocedo();
          mensaje = rta['message'];
        }
      });
    } catch (e) {
      mensaje = e.toString();
    }
    return mensaje;
  }

  void retrocedo() {
    PickingsProvider()
    ..piensaEnviar(false)
    ..piensaSalir(false)
    ..queEnvia('')
    ;
  }

  void salgoYa(BuildContext context) {
    PickingsProvider()
    ..setFactu('')
    ..queEnvia('')
    ..piensaSalir(false)
    ..piensaEnviar(false)
    ..muestraNom(null)
    ..cambiar(false)
    ..estoyFiltrando('')
    ..limpiaCorregir()
    ..quieroFiltrar(false)
    ;
    Navigator.of(context).pop();
  }

  Widget botonesCantidad(LosItems elItem,  BuildContext context, PickingsProvider hacer) {
    Widget miBoton(bool data) {
      return GestureDetector(
        onTap: (){
          hacer.modificaCantsCorregir(data ? 1 : -1, elItem.itemCode!);
        },
        onLongPress: (){
          hacer.setCantsCorregir(data ? int.parse(elItem.quantity!) : 0, elItem.itemCode!);
        },
        child: Icon(
          data ? Icons.add_circle_rounded : Icons.remove_circle,
          color: data ? miTheme.dGreen.withAlpha(125) : miTheme.red.withAlpha(125),
          size: sh(0.035, context),
        ),
      );
    }
    return SizedBox(
      width: sw(0.2, context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          miBoton(false),
          miBoton(true)
        ],
      ),
    );
  }

  Widget botonFiltrar(bool data, PickingsProvider hacer, BuildContext context) {
    return GestureDetector(
      onTap: (){
        hacer
        ..estoyFiltrando('')
        ..quieroFiltrar(data)
        ;
      },
      child: Container(
        margin: EdgeInsets.only(left: sw(0.02, context)),
        padding: EdgeInsets.all(sw(0.01, context)),
        decoration: BoxDecoration(
          color: miTheme.primary.withAlpha(150),
          borderRadius: BorderRadius.circular(50)
        ),
        child: Icon(
          Icons.filter_alt_outlined,
          color: miTheme.white,
        )
      ),
    );
  }

  GestureDetector siNoBoton(String que, Function ejecuta, BuildContext context) {
    return GestureDetector(
      onTap: () => ejecuta(),
      child: Container(
        padding: EdgeInsets.all(sw(0.02, context)),
        width: sw(0.15, context),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: que == 'Si' ? Colors.grey : miTheme.red.withAlpha(200)
        ),
        child: Text(
          que,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: miTheme.white,
            fontSize: sh(0.02, context)
          ),
        ),
      ),
    );
  }
}