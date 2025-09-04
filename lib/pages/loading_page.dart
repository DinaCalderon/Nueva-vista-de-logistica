

import 'dart:async';
import 'dart:io';


import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/conectar_api.dart';
// import 'package:contados_logistica/pages/logisticaPage/main_page_logistica.dart';
import 'package:contados_logistica/pages/widgets/upgrade_version.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/models/combos_model.dart';
import 'package:contados_logistica/models/lista_model.dart';
import 'package:contados_logistica/models/user_model.dart';
import 'package:contados_logistica/pages/login_page.dart';
import 'package:contados_logistica/pages/logisticaPage/logistica_main_page.dart';
import 'package:contados_logistica/pages/transportadoresPages/transportadores_main_page.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/widgets/circular.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => LoadingPageState();
}

class LoadingPageState extends State<LoadingPage> {

  ///VARIABLE QUE MARCA EL INICIO DEL PROCESO
  late bool iniciado;

  ///VARIABLE QUE LLEVA EL PORCENTAJE DE DATOS CARGADOS
  late int carga;

  ///VARIABLE GUARDA SI UN DATO YA FUE CARGADO
  late List<String> agregados;

  ///VARIABLE QUE MUESTRA SI SE ESTÁ HACIENDO UN PROCESO
  late bool procesando;

  late bool errorCarga;


  @override
  void initState() {
    super.initState();
    agregados  = [];
    errorCarga = false;
    iniciado   = false;
    procesando = true;
    carga = 0;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final connected = Provider.of<InternetConnectionStatus>(context);
    final wifi = connected ==  InternetConnectionStatus.connected;
    
    ///SI LA VARIABLE "INICIADO" ES FALSE REINICIA LA CARGA
    if (iniciado == false) {
      setState(() {iniciado = true; procesando = true;});
      agregarBancos();
    }

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            children: [
              SizedBox(height: sh(0.2, context),),
              Column(
                children: [
                  Image.asset(
                    'assets/imgs/logoPrincipal.png',
                    height: sh(0.18, context),
                  ),
                  Text('v. ${PickingsProvider().soyIOS(context) ? iOSappVersion : appVersion}'),
                  SizedBox(height: sh(0.05, context),)
                ],
              ),
              iniciado && carga == 0 && !procesando ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      !wifi ? mostrarAlerta('Error de conexión', context) :
                      setState(() {
                        carga = 0;
                        iniciado   = false;
                        errorCarga = false;
                        procesando = true;
                      });
                    },
                    child: Container(
                      width: sw(0.4, context),
                      padding: EdgeInsets.all(sw(0.02, context)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(sw(0.05, context)),
                        boxShadow: [
                          BoxShadow(
                            color: miTheme.primary.withValues(alpha: 0.3),
                            blurRadius: 15,
                            offset: Offset(0, sh(0.005, context)),
                          )
                        ],
                        color: miTheme.mid
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.refresh_rounded,
                            color: miTheme.light,
                          ),
                          Text('  Volver a cargar',
                            style: TextStyle(
                              fontSize: sh(0.02, context),
                              color: miTheme.light,
                              fontWeight: FontWeight.bold
                            )
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ) : procesando && carga == 0 ? Center(child: cPro(true),) : 
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: sh(0.025, context),
                    width: sw(carga == 0 ? 1 * 0.09 : carga * 0.09, context),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: miTheme.secundary
                    ),
                  ),
                  Text('${carga==0 ? '' : carga}0 %')
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> agregarBancos() async {
    Future.delayed(const Duration(milliseconds: 300));
    try {
      await solicitarBancos().then((v){
        PickingsProvider().addInitInfo(v);
        calidadImgs      = v.calidadImgs ?? 50;
        iOSserverVersion = v.iOSversion!;
        serverVersion    = v.version!;
        hayReen          = v.hayReenvios!;
      }).whenComplete((){
        !agregados.contains('listas') ? aumenta(4, 'listas') : null;
        preCarga(boxUser.get('token') != null);
      });
    } catch (e) {
      cambioError(true);
      aumenta(10, 'nada');
    }
  }

  Future<void> preCarga(bool hay) async {
    Future.delayed(const Duration(milliseconds: 500));
    

    if(hay) {
      enRuta = boxUser.get('enRuta') == 'true';
      try {
        if (boxUser.get('combos') != null) {
          losCombos = <Combos>[];
          for (final unCombo in boxUser.get('combos')!.split('|')) {
            final elCombo = unCombo.split(':::');
            final idCombo = elCombo[0].split('+++')[0];
            final esBase  = elCombo[0].split('+++')[1] == 'true';
            var misItems = <Items>[];
            for (final items in elCombo[1].split('---')) {
              misItems.add(Items(
                code:     items.split('***')[0],
                item:     items.split('***')[1],
                quantity: items.split('***')[2]
              ));
            }
            losCombos.add(Combos(
              idCombo: idCombo,
              esBase : esBase,
              items  : misItems
            ));
          }
        }
        infoUsuario = ApiUser(
          token : boxUser.get('token'),
          user  : User(
            id                   : int.parse(boxUser.get('id')!),
            sede                 : boxUser.get('sede'),
            name                 : boxUser.get('name'),
            email                : boxUser.get('email'),
            emailVerifiedAt      : boxUser.get('emailVerifiedAt'),
            twoFactorConfirmedAt : boxUser.get('twoFactorConfirmedAt'),
            currentTeamId        : boxUser.get('currentTeamId'),
            profilePhotoPath     : boxUser.get('profilePhotoPath'),
            cedula               : boxUser.get('cedula'),
            placa                : boxUser.get('placa'),
            rol                  : boxUser.get('rol'),
            estado               : boxUser.get('estado'),
            createdAt            : boxUser.get('createdAt'),
            updatedAt            : boxUser.get('updatedAt'),
            profilePhotoUrl      : boxUser.get('profilePhotoUrl'),
          )
        );
        !agregados.contains('boxToken') ? aumenta(3, 'boxToken') : null;
        agregarPickings(boxUser.get('pickings') != null);
      } catch (e) {
        cambioError(true);
        aumenta(10, 'nada');
      }
    } else {
      aumenta(10, 'nada');
    }
  }

  Future<void> agregarPickings(bool tiene) async {
    Future.delayed(const Duration(milliseconds: 500));
    try {
      if(tiene) {
        lasListas = [];
        lasListasReenv = [];
        final buscoAqui = ['listaPicks', 'listaReenv'];
        var losPick = boxUser.get('pickings')!.split('|||');
        for (final aqui in buscoAqui) {
          var iter = aqui == 'listaPicks' ? boxPick.get(aqui) ?? [] : boxPickReenv.get(aqui) ?? [];
          var unosPick = <Data>[];
          if (iter.isNotEmpty) {
            for (final i in iter) {
              final data = i.split('+++');
              final encabezado = data[0].split(':::');
              final facturas = data[1].split('|||');
              final pick = Data(
                uHBTCodAlistamient : encabezado[0],
                docEntry           : encabezado[1],
                docNum             : encabezado[2],
                docDate            : encabezado[3],
                cardCode           : encabezado[4],
                cardName           : encabezado[5],
                slpCode            : encabezado[6],
                extraMonth         : encabezado[7],
                extraDays          : encabezado[8],
                groupNum           : encabezado[9],
                docType            : encabezado[10],
                series             : encabezado[11],
                project            : encabezado[12],
                numAtCard          : encabezado[13],
                docTotal           : encabezado[14],
                discPrcnt          : encabezado[15],
                checked            : encabezado[16] == 'true',
                comentario         : encabezado[17],
                esBase             : encabezado[18] == 'true',
                credito            : encabezado[19] == 'true',
                prontoPago         : encabezado[20] == 'true',
                canalComercial     : encabezado[21],
                sistemaOrigen      : encabezado[22],
                queDevs            : false,
                detalle            : []
              );
              for (final det in facturas) {
                final data = det.split('***');
                pick.detalle!.add(Detalle(
                  docEntry       : data[0],
                  itemCode       : data[1],
                  dscription     : data[2],
                  slpCode        : data[3],
                  docNum         : data[4],
                  whsCode        : data[5],
                  ocrCode        : data[6],
                  baseType       : data[7],
                  baseEntry      : data[8],
                  baseLine       : data[9],
                  lineNum        : data[10],
                  taxCode        : data[11],
                  limit          : data[12],
                  quantity       : data[13],
                  price          : data[14],
                  vatPrcnt       : data[15],
                  discPrcnt      : data[16],
                  lineTotal      : data[17],
                  gTotal         : data[18],
                  priceAfVat     : data[19],
                  muestra        : false,
                  subTotal       : data[20],
                  vatSum         : data[21],
                  comentarioRuta : data[22],
                  tax            : double.parse(data[23]),
                  descu          : double.parse(data[24]),
                  taxOnly        : data[25],
                  ean            : data[26],
                ));        
              }
              unosPick.add(pick);
            }
            for (final picks in losPick) {
              for (final lista in unosPick) {
                if (lista.uHBTCodAlistamient == picks) {
                  aqui == 'listaPicks' ? lasListas.add(lista) : lasListasReenv.add(lista);
                } 
              }
            }          
          }
        }
      }
      !agregados.contains('boxPicking') ? aumenta(3, 'boxPicking') : null;
      // agregarVouchers(boxVouchers.isNotEmpty);
    } catch (e) {
      lasListas = [];
      await boxVouchers.delete('vouchers');
      cambioError(true);
      aumenta(10, 'nada');
    }
  }

  // Future<void> agregarVouchers(bool hay) async {
  //   Future.delayed(const Duration(milliseconds: 500));
  //   try {
  //     if(lasListas.isEmpty) {
  //       estosComprobantes = [];
  //     } else if(hay) {
  //       losVoucher = [];
  //       var losVou = boxVouchers.get('vouchers')!;
  //       for (final i in losVou) {
  //         var unosVou = Comprobante();
  //         final datos = i.split(':::');
  //         unosVou = Comprobante(
  //           picking       : datos[0] == '' ? 'null' : datos[0],
  //           banco         : datos[1] == '' ? 'null' : datos[1],
  //           numero        : datos[2] == '' ? 'null' : datos[2],
  //           fecha         : datos[3] == '' ? 'null' : datos[3],
  //           valor         : datos[4] == '' ? 'null' : datos[4],
  //           imagen        : datos[5] == '' ? 'null' : datos[5],
  //           observaciones : datos[6] == '' ? 'null' : datos[6]
  //         );
  //         losVoucher.add(unosVou);
  //       }
  //       PickingsProvider().reconteoVouch();
  //     }
  //     !agregados.contains('vouch') ? aumenta(2, 'vouch') : null;
  //   } catch(e) {
  //     cambioError(true);
  //     losVoucher = [];
  //     aumenta(10, 'nada');
  //   }
  // }

  Future<void> pregunta (bool rta) async {
    if (!rta) {
      agregados = [];
    }
    Future.delayed(const Duration(milliseconds: 250));
    proceder(rta);
  }

  void aumenta(int cuanto, String que) {
    if (que == 'nada') {
      setState(() {
        errorCarga = false;
        carga      = cuanto;
        iniciado   = true;
        procesando = false;
      });
      pregunta(false);
    } else {
      setState(() {carga += cuanto; agregados.add(que);});
      carga == 10 && agregados.length == 3 ? pregunta(true) : null;
    }
  }

  void cambioError(bool data) {
    setState(() {
      errorCarga = data;
    });
  }

  Future<void> proceder(bool es10) async {
    final hacer = PickingsProvider();
    final siEs = Platform.isIOS;
    final rol = boxUser.get('rol') ?? 'null';
    Future.delayed(const Duration(seconds: 1), (){
      errorCarga ? aumenta(0, 'nada') :
      hacer.esMenor(siEs ? iOSappVersion : appVersion, siEs ? iOSserverVersion : serverVersion, siEs) ?
      Timer(const Duration(milliseconds: 300), () => Navigator.push(context, MaterialPageRoute(builder: (context) => UpgradeAppPage(url: siEs ? upgradeIos : upgradeAndroid)))) :
      Timer(const Duration(milliseconds: 300), () => Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (context) =>
        es10 ?
        rol == 'admin' ? const LogisticaMainPage() :
        boxUser.get('token') != null ?
        const TransportMainPage() :
        const LoginPage() :
        const LoginPage()
      )));       
    });
    hacer.granTotal();
  }
}