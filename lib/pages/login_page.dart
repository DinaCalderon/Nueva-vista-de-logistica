// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import 'package:contados_logistica/functions/conectar_api.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/logisticaPage/logistica_main_page.dart';
import 'package:contados_logistica/pages/transportadoresPages/transportadores_main_page.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/pages/widgets/upgrade_version.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/widgets/circular.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
 
  final _formKey   = GlobalKey<FormBuilderState>();
  final _user      = TextEditingController();
  final _pass      = TextEditingController();
  var musestraPass = true;
  String ? _elUser;
  String ? _elPass;
  late FocusNode _focus0;
  late FocusNode _focus1;
  var colorList = <Color>[];
  var procesando = false;
  var esLogistic = false;
  late bool goAhead;

  @override
  void initState() {
    goAhead = false;
    _focus0 = FocusNode();
    _focus1 = FocusNode();
    for (var i = 0; i < 1000; i++) {
      colorList.add(miTheme.fourth.withAlpha(255));
    }
    for (var i = 255; i > -1; i--) {
      colorList.add(miTheme.fourth.withAlpha(i));
    }
    super.initState();
  }

  @override
  void dispose() {
    _focus0.dispose();
    _focus1.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (goAhead) {
      ejecutarLogin();
    }
    return SafeArea(
      child: Scaffold(
        backgroundColor: miTheme.fourth,
        body: Stack(
          children: [
            Column(
              children: [
                SizedBox(height: sh(0.025, context)),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: sh(0.25, context),),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: miTheme.primary,
                            boxShadow: [
                              BoxShadow(
                                color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
                                blurRadius: 15,
                                offset: Offset(0, sh(0.015, context)),
                              )
                            ]
                          ),
                          margin: EdgeInsets.all(sh(0.03, context)),
                          padding: EdgeInsets.all(sw(0.03, context)),
                          height: sh(0.4 , context),
                          width: sw(0.9, context),
                          child: FormBuilder(
                            key: _formKey,
                            child: 
                            procesando ? Center(child: SizedBox(
                              height: sh(0.1, context),
                              width: sh(0.1, context),
                              child: cPro(false))
                            ) :
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () => setState(() => esLogistic = esLogistic ? false : true),
                                      child: SizedBox(
                                        height: sh(0.035, context),
                                        width: sw(0.25, context),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Logística ',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color:miTheme.light
                                              ),
                                            ),
                                            Icon(
                                              esLogistic ? Icons.check_box : Icons.crop_square,
                                              color: esLogistic ? miTheme.light : miTheme.secundary,
                                              size: sw(0.04, context),
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: sw(0.03, context)),
                                  decoration: BoxDecoration(
                                    color: miTheme.white,
                                    borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: FormBuilderTextField(
                                    name: 'user',
                                    focusNode: _focus0,
                                    controller: _user,
                                    textCapitalization: TextCapitalization.characters,
                                    keyboardType: TextInputType.text,
                                    autovalidateMode: AutovalidateMode.onUserInteraction,
                                    enableSuggestions: true,
                                    decoration: InputDecoration(
                                      icon: Icon(
                                        esLogistic ? Icons.person : Icons.local_shipping,
                                        color: miTheme.third,
                                      ),
                                      hintText: esLogistic ? 'Usuario' : 'Placa',
                                      border : const OutlineInputBorder(
                                        borderSide : BorderSide.none
                                      ),
                                    ),
                                    onChanged: (v){
                                      setState(() => _elUser = v);
                                    },
                                    onEditingComplete: (){
                                      _formKey.currentState!.validate();
                                      _focus1.requestFocus();
                                    },
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: sw(0.03, context)),
                                  decoration: BoxDecoration(
                                    color: miTheme.white,
                                    borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: Stack(
                                    children: [
                                      FormBuilderTextField(
                                        name: 'pass',
                                        obscureText: musestraPass,
                                        decoration: InputDecoration(
                                          icon: Icon(Icons.key, color: miTheme.third),
                                          hintText: 'Contraseña',
                                          border : const OutlineInputBorder(
                                            borderSide : BorderSide.none
                                          ),
                                        ),
                                        focusNode: _focus1,
                                        controller: _pass,
                                        keyboardType: TextInputType.text,
                                        autovalidateMode: AutovalidateMode.onUserInteraction,
                                        onChanged: (v){
                                          setState(() => _elPass = v!.isEmpty ? null : v);
                                        },
                                        onEditingComplete: () => hacerProceso(),
                                      ),
                                      Positioned(
                                        right: 0,
                                        top: sh(0.02, context),
                                        child: GestureDetector(
                                          onTap: () => setState(() => musestraPass = musestraPass ? false : true),
                                          child: Icon(
                                            musestraPass ?
                                            Icons.remove_red_eye_outlined :
                                            Icons.remove_red_eye,
                                            color: musestraPass ? miTheme.fourth : miTheme.primary,
                                          ),
                                        )
                                      )
                                    ]
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => hacerProceso(),
                                  child: Icon(
                                    Icons.double_arrow_rounded,
                                    color: laPregunta() ? miTheme.mid : miTheme.light,
                                    size: sw(0.2, context),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                height: sh(0.3, context),
                width: sw(1, context),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.bottomCenter,
                    colors: colorList
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: sh(0.025, context),),
                    Image.asset(
                      'assets/imgs/logoPrincipal.png',
                      height: sh(0.15, context),
                    ),
                    Text(
                      'App Transportadores',
                      style: TextStyle(
                        fontSize: sh(0.03, context),
                        fontWeight: FontWeight.bold,
                        color: miTheme.primary
                      ),
                    ),
                    Text(
                      'v. ${PickingsProvider().soyIOS(context) ? iOSappVersion : appVersion}',
                      style: TextStyle(
                        fontSize: sh(0.015, context),
                        color: miTheme.secundary
                      ),
                    ),
                    Text(
                      'Login:',
                      style: TextStyle(
                        fontSize: sh(0.025, context),
                        fontWeight: FontWeight.bold,
                        color: miTheme.primary
                      ),
                    ),
                  ],
                ),
              )
            ),
          ]
        ),
      )
    );
  }

  void hacerProceso() {
    _focus1.unfocus();
    if (laPregunta()) {
      showIndications(context, 'Error', 'Datos incompletos');
    } else {
      cambiaProcesa(true);
      agregarBancos();
    }
  }

  ///AQUI LLAMO EL API LOGIN ENTRGÁNDOLE PLACA Y CEDULA
  void ejecutarLogin() async {
    setState(() => goAhead = false);
    final form = _formKey.currentState!;
    

    var user = _elUser;
    final pass = _elPass;
    if (
      form.saveAndValidate() &&
      user != null &&
      pass != null
    ) {
      user = esLogistic ? user.toLowerCase() : user;
      if (urlApi != '') {
        await loginApi(user, pass, esLogistic, context).then((v) async {
          elTiempo = DateTime.now();
          if(v.token == null && context.mounted) {
            cambiaProcesa(false);
            showIndications(context, 'Respuesta', v.message!);
          } else {
            if (context.mounted) {
              await PickingsProvider().guardaInfoUser(v).whenComplete(() {
                cambiaProcesa(false);
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                  return esLogistic ? const LogisticaMainPage() : const TransportMainPage();
                }));
              });              
            }
          }
        });
      }
    } else {
      showIndications(context, 'Error', 'Datos incompletos');
      cambiaProcesa(false);
    }
  }

  
  void agregarBancos() {
    solicitarBancos().then((v) async {
      if (v.url! != 'Nada') {
        final platform = PickingsProvider().soyIOS(context);
        final laVersion = platform ? iOSappVersion : appVersion;
        final serverVer = platform ? v.iOSversion! : v.version!;

        if (PickingsProvider().esMenor(laVersion, serverVer, platform)) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => UpgradeAppPage(url: platform ? v.upgradeIos! : v.upgradeAndroid!)));
          cambiaProcesa(false);
        } else {
          await PickingsProvider().addInitInfo(v).whenComplete(() => Future.delayed(const Duration(seconds: 1), () => setState(() => goAhead = true)));
        }
      } else {
        mostrarAlerta('Información no recibida o fallo de conexión', context);
        cambiaProcesa(false);
      }
    });
  }

  void cambiaProcesa(bool data) => setState(() => procesando = data);

  bool laPregunta() => [_elUser, _elPass].contains(null);
}