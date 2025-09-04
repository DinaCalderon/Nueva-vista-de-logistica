import 'dart:async';

import 'package:contados_logistica/models/api_images_model.dart';
import 'package:contados_logistica/pages/transportadoresPages/comprobantesPage/lista_comprobantes_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
// import 'package:contados_logistica/pages/transportadoresPages/widgets/lista_comprobantes_pendientes.dart';
// import 'package:contados_logistica/pages/transportadoresPages/widgets/lista_imagenes_pendientes_page.dart';
// import 'package:contados_logistica/pages/transportadoresPages/extraPages/lista_comprobantes_pendientes.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/conectar_api.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/functions/sync_pickings.dart';
// import 'package:contados_logistica/pages/transportadoresPages/lista_vouchers_page.dart';
import 'package:contados_logistica/pages/transportadoresPages/extraPages/lista_pickings.dart';
import 'package:contados_logistica/pages/transportadoresPages/widgets/iniciar_ruta.dart';
import 'package:contados_logistica/pages/widgets/logout_button.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/pages/widgets/relog_button.dart';
import 'package:contados_logistica/pages/widgets/upgrade_version.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/utils/int_format.dart';
import 'package:contados_logistica/widgets/circular.dart';

class TransportMainPage extends StatefulWidget {
  const TransportMainPage({super.key});

  @override
  State<TransportMainPage> createState() => _TransportMainPageState();
}

class _TransportMainPageState extends State<TransportMainPage> {

  late FocusNode focoPick;
  final _formKey  = GlobalKey<FormBuilderState>();
  late bool cargando;
  late bool quieroPick;
  late bool quieroCombos;
  late bool quiereEnviarPicks;
  late bool finalEnvios;
  late bool esBase;
  late bool sinVouchers;
  String sending = '';

   @override
  void initState() {
    focoPick             = FocusNode();
    cargando             = false;
    quieroPick           = false;
    quieroCombos         = false;
    quiereEnviarPicks    = false;
    finalEnvios          = false;
    esBase               = false;
    sinVouchers          = false;
    PickingsProvider().granTotal();
    super.initState();
  }

  @override
  void dispose() {
    focoPick.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final connected = Provider.of<InternetConnectionStatus>(context);
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    final wifi = connected == InternetConnectionStatus.connected;
    var listaPicks = hacer.dividirPicks();
    
    if (quieroPick) {
      pedirPick (hacer, context);
    }
    if (quieroCombos) {
      pedirCombos (hacer, context);
    }
    if (quiereEnviarPicks) {
      hacerEnviarPicks (hacer, context);
    }
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              margin: EdgeInsets.all(sw(0.02, context)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          final platform = hacer.soyIOS(context);
                          Navigator.push(context, MaterialPageRoute(builder: (context){
                            return UpgradeAppPage(url: platform ? upgradeIos : upgradeAndroid);
                          }));
                        },
                        child: Image.asset(
                          'assets/imgs/logoPrincipal.png',
                          height: sh(0.05, context),
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const LogAgain();
                        })),
                        child: Text(
                          infoUsuario.user!.placa ?? 'Sin Placa',
                          style: TextStyle(
                            fontSize: sh(0.02, context),
                            fontWeight: FontWeight.bold,
                            color: miTheme.secundary
                          ),
                        ),
                      ),
                      salida(context, hacer),
                    ],
                  ),
                  SizedBox(height: sh(0.025, context),),
                  enRuta ? Container() :
                  FormBuilder(
                    key: _formKey,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (!cargando) {
                              setState(() => esBase = esBase ? false : true);
                              focoPick.requestFocus();
                            }
                          },
                          child: SizedBox(
                            width: sw(0.2, context),
                            child: Column(
                              children: [
                                Icon(
                                  esBase ? Icons.circle : Icons.circle_outlined,
                                  size: sw(0.1, context),
                                  color: miTheme.secundary,
                                ),
                                SizedBox(
                                  width: sw(0.15, context),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        esBase ? 'TAT <-> ' : 'BASE <-> ',
                                        style: TextStyle(
                                          fontSize: sh(0.007, context),                                          
                                          color: miTheme.primary
                                        )
                                      ),
                                      Text(
                                        esBase ? 'BASE' : 'TAT',
                                        style: TextStyle(
                                          fontSize: sh(0.012, context),
                                          fontWeight: FontWeight.bold,
                                          color: miTheme.primary
                                        ),
                                      )
                                    ],
                                  )
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: sw(0.5, context),
                          height: sh(0.05, context),
                          child: FormBuilderTextField(
                            name: 'pickingNumber',
                            focusNode: focoPick,
                            keyboardType: TextInputType.number,
                            onTapOutside: (p){
                              if (p.down) focoPick.unfocus();
                            },
                            decoration: InputDecoration(
                              labelText: 'Número de ${esBase ? 'Cargue' : 'Picking'}',
                              filled: true,
                              fillColor: miTheme.white,
                              border: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(20.0),
                                ),
                                borderSide: BorderSide(
                                  color: miTheme.primary,
                                  width: 1.0,
                                ),
                              ),
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                              FilteringTextInputFormatter.deny(RegExp('[a-zA-Z]'))
                            ],
                            validator: (value){
                              if (value!.isEmpty) {
                                return 'Indicar número de ${esBase ? 'cargue' : 'picking'}';
                              }
                              return null;
                            },
                            onEditingComplete: () {
                              procesoPedir(wifi);
                            },
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            procesoPedir(wifi);
                          },
                          child: SizedBox(
                            width: sw(0.2, context),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.add_circle_outline,
                                  size: sw(0.1, context),
                                  color: miTheme.secundary,
                                ),
                                Text(
                                  'Agregar',
                                  style: TextStyle(
                                    fontSize: sh(0.01, context)
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  ),
                  SizedBox(height: sh(0.02, context),),
                  // lasListasReenv.isNotEmpty && lasListas.isEmpty ? GestureDetector(
                  //   onTap: () {},
                  //   child: reenvPick(hacer, context)
                  // ) :
                  lasListas.isEmpty ?
                  cargando ? Expanded(child: estoyPensando()) : Container() :
                  Expanded(
                    child: cargando ? estoyPensando() :
                    laLista(hacer, listaPicks, context)
                  )
                ],
              ),
            ),
            lasListas.isNotEmpty ? Container() :
            Positioned(
              right: sw(0.02, context),
              bottom: sh(0.01, context),
              child: GestureDetector(
                onTap: cargando ? () {} : () async {
                  hacer.cambiar(true);
                  void dice(String que) {
                    Timer(const Duration(milliseconds: 300), (){
                      mostrarAlerta(que, context);
                      hacer.cambiar(false);
                      hacer.setVouPendientes(false);
                    });
                  }
                  if (boxVouchPend.get('valorPendiente') != null) {
                    basicAlert(
                      context, 'Atención', 'Tiene comprobantes por registrar, desea registrarlos?',
                      () {
                        
                        hacer
                        ..setVouPendientes(true)
                        ..cambiar(false)
                        ..getVouchers()
                        ..pendientesHive(false)
                        ;

                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return const ListaComprobantesPage();
                        }));
                      }
                    );
                  } else {
                    pideVouchersPendientes().then((v) {
                      if (v.status == 'success') {
                        
                        Timer(const Duration(milliseconds: 300), (){
                          basicAlert(
                            context, 'Atención', 'Tiene comprobantes por registrar, desea registrarlos?',
                            () {
                              hacer.setVouPendientes(true);
                              if (v.picksFaltaDinero!.isNotEmpty) {
                                final picksFalta = v.picksFaltaDinero![0];
                                final valor      = picksFalta.faltante!;
                                final picks      = '${picksFalta.pick}';
                                final sistema    = picksFalta.sistema!;
                                final docusVal   = <ValorFacturas>[];
                                for (final i in picksFalta.valorFacturas!) {
                                  docusVal.add(i);
                                }
                                hacer.setPendientes(valor, picks, sistema, docusVal);
                              }
                              hacer.cambiar(false);
                              Navigator.push(context, MaterialPageRoute(builder: (context){
                                return const ListaComprobantesPage();
                              }));
                            }
                          );
                        });
                      } else if (v.status == 'nada') {
                        dice('No tiene comprobantes pendientes');
                      } else if (v.status == 'bdd') {
                        dice('fallo con la solicitud vuelva a intentarlo');
                      } else {
                        dice('fallo de conexión');
                      }
                    });
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(sw(0.02, context)),
                  decoration: BoxDecoration(
                    color: buscandoFaltantes ? miTheme.secundary : miTheme.primary,
                    borderRadius: BorderRadius.circular(sw(0.02, context))
                  ),
                  child: Icon(
                    Icons.difference,
                    color: miTheme.white,
                  ),
                ),
              )
            ),
            lasListas.isNotEmpty ? enRuta ? Container() :
            Positioned(
              bottom: 0,
              right: sw(0.35, context),
              child: GestureDetector(
                onTap: () => preguntaIniciaRuta(hacer, context),
                child: Container(
                  padding: EdgeInsets.all(sw(0.02, context)),
                  alignment: Alignment.center,
                  width: sw(0.3, context),
                  decoration: BoxDecoration(
                    color: miTheme.primary,
                    borderRadius: BorderRadius.circular(sw(0.02, context))
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.fire_truck,
                        size: sw(0.05, context),
                        color: miTheme.light,
                      ),
                      Text(
                        'Iniciar Ruta',
                        style: TextStyle(
                          fontSize: sh(0.02, context),
                          color: miTheme.light
                        ),
                      )
                    ],
                  ),
                ),
              )
            ) : Container(),
            muestraAlgo() || cargando ? Container() :
            Positioned(
              bottom: sw(0.02, context),
              right: sw(0.02, context),
              child: Column(
                children: [
                  // cargando || superTotal == 0 ? Container() :
                  GestureDetector(
                    onTap: () {
                      hacer
                      ..cambiar(false)
                      ..getVouchers()
                      ..cierroAgregarVouch()
                      ;
                      Navigator.push(context, MaterialPageRoute(builder: (context){
                        return const ListaComprobantesPage();
                      }));
                    },
                    child: Container(
                      padding: EdgeInsets.all(sw(0.02, context)),
                      margin: EdgeInsets.only(top: sh(0.02, context)),
                      decoration: BoxDecoration(
                        color: hacer.totalPendienteActu() == int.parse(hacer.totalPriceFact()) ? miTheme.third : miTheme.primary,
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.arrow_right_outlined,
                                color: miTheme.light,
                                size: sw(0.075, context),
                              ),
                              Text(
                                'Comprobantes: ',
                                style: TextStyle(
                                  color: miTheme.light
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: sw(0.5, context),
                            child: Text(
                              '\$${hacer.totalPendienteActu()}'.formatDecimal(),
                              textAlign: TextAlign.end,
                              style: _style(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  cargando ? Container() :
                  GestureDetector(
                    onTap: () {
                      void hagoEsto(){
                        basicAlert(context, 'Advertencia', '${sinVouchers ? 'Faltan comprobantes por registrar, ' : ''} ${sinVouchers ? 'r' : 'R'}ealmente quiere enviar pickings',
                          () async {
                            cambiar(true);
                            quieroEnviar('picks', true);
                          }
                        );
                      }
                      if (lasListas.any((e) => !e.esBase!)) {
                        if (lasListas.any((e) => !e.checked!) || !hacer.montoVou()) {
                          mostrarAlerta('Aún hay facturas por cobrar o el monto de los comprobantes no es el permitido', context);
                        } else {
                          hagoEsto();
                        }
                      } else {
                        if (lasListas.every((e) => e.checked!)) {
                          quieroEnviar('sinVouchers', boxVouchers.get('vouchers') == null);
                          hagoEsto();
                        } else {
                          quieroEnviar('sinVouchers', boxVouchers.get('vouchers') == null);
                          mostrarAlerta('Aún hay facturas por cobrar', context);
                        }
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(sw(0.02, context)),
                      margin: EdgeInsets.only(top: sh(0.02, context)),
                      decoration: BoxDecoration(
                        color: miTheme.primary,
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.arrow_right_outlined,
                                color: miTheme.light,
                                size: sw(0.075, context),
                              ),
                              Text(
                                'Enviar Pickings: ',
                                style: TextStyle(color: miTheme.light),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: sw(0.5, context),
                            child: Text(
                              '\$${hacer.totalPriceFact()}'.formatDecimal(),
                              textAlign: TextAlign.end,
                              style: _style(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            preguntaSale ? muestraSalir(context, connected, hacer) : Container()
          ],
        ),
      )
    );
  }

  void procesoPedir(bool wifi) {
    void pido() => procedeBuscarPicking(wifi);
    if (lasListas.isEmpty) {
      pido();
    } else if (
      (esBase && lasListas.any((e) => !e.esBase!)) || 
      !esBase && lasListas.any((e) => e.esBase!)
    ){
      mostrarAlerta('No debe mezclar procesos de TAT con procesos de BASE', context);
    } else {
      pido();
    }
  }

  bool muestraAlgo() {
    var rta = true;
    if (lasListas.any((e) => e.checked!)) {
      rta = false;
    }
    return rta;
  }
  
  TextStyle _style (BuildContext context) {
    return TextStyle(
      fontSize: sh(0.03, context),
      fontWeight: FontWeight.bold,
      color: miTheme.light
    );
  }

  void procedeBuscarPicking(bool wifi) {
    cambiar(true);
    if(wifi) {
      pideVouchersPendientes().then((v) {
        if (v.status == 'success' && context.mounted) {
          cambiar(false);
          Timer(const Duration(milliseconds: 300), (){
            mostrarAlerta('Tiene comprobantes por registrar o corregir', context);
          });
        } else {
          revisa();
        }
      });
    } else {
      cambiar(false);
      mostrarAlerta('Fallo de conexión', context);
    }
  }

  void revisa() {
    final hacer = Provider.of<PickingsProvider>(context, listen: false);
    final data  = _formKey.currentState!.fields['pickingNumber']!.value.toString();
    focoPick.unfocus();
    if (checkForm()) {
      showIndications(context, 'Error', 'No hay datos por agregar');
      cambiar(false);
    } else if (hacer.existePick(data)){
      showIndications(context, 'Error', '${esBase ? 'Cargue' : 'Picking'} ya agregado');
      cambiar(false);
    } else {
      quieroEnviar('pidoPick', true);
    }
  }
    
  ///AQUÍ CAMBIA LA VARIABLE CARGANDO ENTRE TRUE Y FALSE
  void cambiar(bool data) {
    setState(() => cargando = data);
  }

  void quieroEnviar(String que, bool estado) {
    setState(() {
      que == 'picks'      ? quiereEnviarPicks    = estado :
      que == 'final'      ? finalEnvios          = estado :
      que == 'pidoPick'   ? quieroPick           = estado :
      que == 'pideCombos' ? quieroCombos         = estado :
      que == 'sinVouchers'? sinVouchers          = estado :
      null;
    });
  }

  void pedirPick(PickingsProvider hacer, BuildContext context) {
    quieroEnviar('pidoPick', false);
    final data = _formKey.currentState!.fields['pickingNumber']!.value.toString();
    
    solicitarLista(data, esBase).then((v) {
      Timer(const Duration(milliseconds: 300), (){
        if (v.status == 'success') {
          hacer.guardarPicks(v.data!, esBase);
          quieroEnviar('pideCombos', true);
        } else {
          if (v.message == 'Unauthenticated.') {
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return const LogAgain();
            }));
          } else {
            showIndications(context, 'Error', '${esBase ? 'Cargue' : 'Picking'} ya procesado, no existe o es muy antiguo');
          }
          cambiar(false);
        }
      });
    });
  }

  void pedirCombos(PickingsProvider hacer, BuildContext context) {
    quieroEnviar('pideCombos', false);
    final data = _formKey.currentState!.fields['pickingNumber']!.value.toString();
    solicitarCombos(data, esBase).then((v) {
      if (v != null && v.status == 'success') {
        hacer.guardarCombos(v.combos!, esBase);
      } else {
        if (context.mounted) showIndications(context, 'Aviso', 'El ${esBase ? 'cargue' : 'picking'} $data no contiene combos');
      }
    });
    cambiar(false);
    _formKey.currentState!.fields['pickingNumber']!.reset();
  }

  Future<void> hacerEnviarPicks(PickingsProvider hacer, BuildContext context) async {
    Future.delayed(const Duration(seconds: 1));
    quieroEnviar('picks', false);
    estoyEnviando('todo');
    await syncEnvio().then((v){
      if (v == 'success') {
        for (final i in hacer.dividirPicks()) {
          hacer.eliminarPick(i.first);          
        }
        hacer.cambiar(false);
        cambiar(false);
        if (context.mounted) {
          mostrarAlerta('Se envió correctamente toda la información', context);
        }
      } else {
        cancelar(hacer, v);
        if (v.contains('Unauthenticated') && context.mounted) {
          Navigator.push(context, MaterialPageRoute(builder: (context){
            return const LogAgain();
          }));
        }
      }
    });
  }
  
  Widget reenvPick (PickingsProvider hacer, BuildContext context) {
    final muestroEsto = <Widget>[];
    for (final i in lasListasReenv) {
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
              Text('\$${i.docTotal}'.formatDecimal())
            ]
          ),
          Text(i.cardName!.toUpperCase()),
          SizedBox(height: sh(0.01, context),)
        ],
      ));
    }
    return muestroEsto.isEmpty ? Container() :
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

  void cancelar(PickingsProvider hacer, String que) {
    mostrarAlerta('Error de envío de información de $que, vuelva a intentarlo', context);
    cambiar(false);
    estoyEnviando('');
    hacer.limpiaEnviados();
  }

  void estoyEnviando(String que) => setState(() => sending = que);

  bool checkForm() {
    final data = _formKey.currentState!.fields['pickingNumber']!.value.toString();
    return  data == 'null' || data.isEmpty;
  }

  Widget estoyPensando() {
    return Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        cPro(true),
        sending == '' ? Container() : Text('Enviando $sending')
      ],
    ));
  }
}