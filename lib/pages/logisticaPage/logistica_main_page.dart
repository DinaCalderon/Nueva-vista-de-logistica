import 'dart:async';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/conectar_api.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/logisticaPage/vista_detalles.dart';
import 'package:contados_logistica/pages/logisticaPage/vista_facturas.dart';
import 'package:contados_logistica/pages/logisticaPage/widgets/detalles_logistica.dart';
import 'package:contados_logistica/pages/widgets/logout_button.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/pages/widgets/relog_button.dart';
import 'package:contados_logistica/pages/widgets/upgrade_version.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/widgets/circular.dart';

class LogisticaMainPage extends StatefulWidget {
  const LogisticaMainPage({super.key});

  @override
  State<LogisticaMainPage> createState() => _LogisticaMainPageState();
}

class _LogisticaMainPageState extends State<LogisticaMainPage> {
  
  late bool revisarPicks;
  late bool revisarFacturas;
  late bool revisarDetalles;
  late bool revisarCombos;
  var estaCargando = '';

  @override
  void initState() {
    super.initState();
    revisarPicks = false;
    revisarFacturas = false;
    revisarDetalles = false;
    revisarCombos = false;
  }
  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    final connected = Provider.of<InternetConnectionStatus>(context);
    if(revisarPicks) {
      pidePicks(hacer);
    }
    if(revisarFacturas) {
      pideFacturas(hacer);
    }
    if(revisarDetalles) {
      pideDetalles(hacer);
    }
    if(revisarCombos) {
      pideCombos(hacer);
    }
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset:false,
        body: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: sw(0.02, context)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          final platform = Theme.of(context).platform == TargetPlatform.iOS;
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
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=> const LogAgain()
                        )),
                        child: Text(
                          infoUsuario.user!.name ?? 'Sin Nombre',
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
                ),
                porConductor.isNotEmpty  ? Text('Lista de Pickings', style: estilo(),) : Container(),
                SizedBox(height: sh(0.02, context),),
                cargando ? Column(
                  children: [
                    SizedBox(height: sh(0.2, context),),
                    Center(child: cPro(true)),
                    SizedBox(height: sh(0.1, context),),
                    Text(estaCargando)
                  ],
                ) : pickingsOnDB.isEmpty ? Container() :
                Expanded(child: 
                  ListView.builder(
                    itemCount: porConductorTmp.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (BuildContext context, index){
                      final transp = porConductorTmp[index];
                      return Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              hacer.listaNueva(transp);
                              Navigator.push(context, MaterialPageRoute(builder: (context){
                                return const VistaDetalles();
                              }));
                            },
                            child: CartaPick(dato: transp)
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Padding(
                              padding: EdgeInsets.all(sw(0.02, context)),
                              child: GestureDetector(
                                onTap: () {
                                  hacer.listaFactusNueva(transp);
                                  Navigator.push(context, MaterialPageRoute(builder: (context){
                                    return const VistaFacturas();
                                  }));
                                },
                                child: Icon(
                                  Icons.refresh_rounded,
                                  size: sh(0.03, context),
                                  color: miTheme.primary,
                                ),
                              ),
                            ),
                          )
                        ]
                      );
                    }
                  )
                )
              ],
            ),
            Positioned(
              right: sh(0.02, context),
              bottom: sh(0.02, context),
              child: GestureDetector(
                onTap: () {
                  // print(boxUser.get('token'));
                  hacer.cambiar(true);
                  setState(() => revisarPicks = true);
                },
                child: Container(
                  padding: EdgeInsets.all(sw(0.01, context)),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: miTheme.secundary,
                    boxShadow: [
                      BoxShadow(
                        color: miTheme.secundary.withValues(alpha: 0.5),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ]
                  ),
                  child: Icon(
                    Icons.refresh,
                    color: miTheme.white,
                    size: sw(0.075, context),
                  ),
                ),
              )
            ),
            !preguntaSale ? Container() :
            Positioned(
              top: 0,
              right: 0,
              child: muestraSalir(context, connected, hacer),
            )
          ]
        )
      )
    );
  }

  void errorPedir(PickingsProvider hacer, String donde) {
    hacer.cambiar(false);
    setState(() => estaCargando = '');
    mostrarAlerta('Falló la solicitud de $donde, inténtelo nuevamente', context);
  }
  
  Future<void> pidePicks(PickingsProvider hacer) async {
    setState(() {
      revisarPicks = false;
      estaCargando = 'Solicitando picks';
    });
    if (infoUsuario.user!.sede == null) {
      mostrarAlerta('Usuario sin sede, debe contactar con sistemas', context);
    } else {
      await pickingsEntregados(infoUsuario.user!.sede!).then((v) {
        if (v.status == 'success') {
          hacer.guardaPickingsDB(v);
          if (v.data!.isEmpty && context.mounted) {
            // ignore: use_build_context_synchronously
            mostrarAlerta('Datos no recibidos o no hay pickings pendientes', context);
            hacer.cambiar(false);
            setState(() => estaCargando = '');
          } else {
            setState(() => revisarFacturas = true);
          }
        } else {
          errorPedir(hacer, 'pickings');
        }
      });
    }
  }

  Future<void> pideFacturas(PickingsProvider hacer) async {
    setState(() {
      revisarFacturas = false;
      estaCargando = 'Solicitando facturas';
    });
    await solicitaFacturas().then((v) {
      if (v.isNotEmpty) {
        hacer.guardaFacturasDB(v);
        setState(() => revisarDetalles = true);
      } else {
        errorPedir(hacer, 'facturas');
      }
    });
  }

  Future<void> pideDetalles(PickingsProvider hacer) async {
    setState(() {
      revisarDetalles = false;
      estaCargando = 'Solicitando detalles';
    });
    await solicitaDetalles().then((v) {
      if (v.isNotEmpty) {
        hacer.guardaDetallesDB(v);
        setState(() => revisarCombos = true);
      } else {
        errorPedir(hacer, 'detalles');
      }
    });
  }

  Future<void> pideCombos(PickingsProvider hacer) async {
    setState(() {
      revisarCombos = false;
      estaCargando = 'Solicitando combos';
    });
    
    
    await solicitarCombosFull().then((v) {
      if (v.status == 'success') {
        hacer.guardaCombosDB(v);
        setState(() => estaCargando = '');
        hacer.cambiar(false);
      } else {
        errorPedir(hacer, 'combos');
      }
    });
  }

  TextStyle estilo() {
    return TextStyle(
      fontWeight: FontWeight.bold,
      color: miTheme.primary,
      fontSize: sh(0.03, context)
    );
  }
}
