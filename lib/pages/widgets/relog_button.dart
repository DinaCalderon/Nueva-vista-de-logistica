import 'package:contados_logistica/models/bancos_model.dart';
import 'package:contados_logistica/pages/webview_page.dart';
import 'package:contados_logistica/pages/widgets/editar_pick_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/conectar_api.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/pages/widgets/upgrade_version.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/widgets/circular.dart';

class LogAgain extends StatefulWidget {
  const LogAgain({super.key});

  @override
  State<LogAgain> createState() => _LogAgainState();
}

var elEstado      = '';
var queProcesa    = '';
var sinReens      = false;
var procesando    = false;
var isObscure     = false;
var quieroFactus  = false;
final _controller = TextEditingController();
late FocusNode elFoco;


class _LogAgainState extends State<LogAgain> {

  @override
  void initState() {
    super.initState();
    elFoco = FocusNode();
  }

  @override
  void dispose() {
    elFoco.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: EdgeInsets.all(sw(0.02, context)),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: sh(0.05, context),),
                    Image.asset(
                      'assets/imgs/logoPrincipal.png',
                      height: sh(0.18, context),
                    ),
                    Text(
                      procesando
                      ? 'Procesando... $queProcesa' : 'Actualizar ${elEstado == 'Sesión'
                      ? 'Sesión' : elEstado == 'Picks' ? 'Pick' : 'Sesión o Pick'}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: sh(0.03, context),
                        fontWeight: FontWeight.bold,
                        color: miTheme.primary
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: sh(0.03, context)),
                      padding: EdgeInsets.symmetric(
                        vertical: sw(0.05, context),
                        horizontal: sw(0.02, context),
                      ),
                      width: sw(0.75, context),
                      // height: sh(0.375, context),
                      decoration: BoxDecoration(
                        color: miTheme.primary,
                        borderRadius: BorderRadius.circular(10)
                      ),
                      alignment: Alignment.center,
                      child: Stack(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                infoUsuario.user!.rol == 'conductor'
                                ? infoUsuario.user!.placa!
                                : infoUsuario.user!.name!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: sh(0.03, context),
                                  color: miTheme.light
                                ),
                              ),
                              SizedBox(height: sh(0.02, context),),
                              procesando ? cPro(false) :
                              Column(
                                children: [
                                  quieroModificar(hacer, context, 'Sesión'),
                                  quieroModificar(hacer, context, 'Inspección'),
                                  // quieroModificar(hacer, context, 'Picks'),
                                ],
                              ),
                              procesando ? Container() :
                              elEstado == 'Sesión'
                              ? Column(
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(top: sh(0.02, context)),
                                    width: sw(0.65, context),
                                    decoration: BoxDecoration(
                                      color: miTheme.light,
                                      borderRadius:BorderRadius.circular(10)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        SizedBox(
                                          width: sw(0.5, context),
                                          child: TextField(
                                            controller: _controller,
                                            focusNode: elFoco,
                                            autofocus: true,
                                            obscureText: isObscure,
                                            onChanged: (v) => setState(() => isObscure = true),
                                            onEditingComplete:() {
                                              if (_controller.text !='') {
                                                setState(() {
                                                  procesando = true;
                                                  queProcesa = 'Sesión';
                                                });
                                                procesar(hacer, context);
                                              }
                                            },
                                            decoration: const InputDecoration(
                                              border: InputBorder.none,
                                              hintText: 'Clave del usuario',
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() => isObscure = isObscure ? false : true);
                                          },
                                          child: Icon(!isObscure
                                            ? Icons.remove_red_eye
                                            : Icons.remove_red_eye_outlined,
                                            color:miTheme.primary,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  procesando ? Container() :
                                  GestureDetector(
                                    onTap: () {
                                      if (_controller.text !='') {
                                        setState(() {
                                          procesando = true;
                                          queProcesa = 'Sesión';
                                        });
                                        procesar(hacer, context);
                                      }
                                    },
                                    child: Icon(
                                      Icons.double_arrow_rounded,
                                      color:
                                        _controller.text == ''
                                        ? miTheme.mid
                                        : miTheme.light,
                                      size: sw(0.2, context),
                                    ),
                                  ),
                                ],
                              )
                              : elEstado == 'Picks'
                              ? Container(
                                width: sw(0.6, context),
                                height: sh(0.18, context),
                                color: miTheme.white,
                                child: ListView.builder(
                                  itemCount: picksPlaca.length,
                                  itemBuilder: (context, index) {
                                    final este = picksPlaca[index];
                                    final puede = este.habilitarEdicion == 1;
                                    return Padding(
                                      padding: EdgeInsets.only(bottom: sh(puede ? 0.01 : 0.0075, context)),
                                      child: GestureDetector(
                                        onTap:() {
                                          if (puede) {
                                            setState(() {
                                              queProcesa = 'facturas ${este.uHBTCodAlistamient}';
                                              procesando = true;
                                            });
                                            hacer.pickCorregir(este);
                                            buscarFactus(este.uHBTCodAlistamient!, hacer);
                                          }
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                                          children: [
                                            Text(
                                              '${este.uHBTCodAlistamient}',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: sh(puede ? 0.025 : 0.018, context),
                                                fontWeight: FontWeight.bold,
                                                color: puede ? Colors.black : Colors.grey.shade500
                                              ),
                                            ),
                                            Text(
                                              hacer.fechaOrdenada(este.createdAt!.split('T').first),
                                              style: TextStyle(
                                                fontSize: sh(puede ? 0.016 : 0.012, context),
                                                color: puede ? Colors.black : Colors.grey.shade500
                                              )
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              )
                              : Container()
                            ],
                          ),
                          elEstado == '' ? Container() :
                          regresa()
                        ],
                      ),
                    )
                  ],
                ),
              ),
              procesando ? Container() :
              Positioned(
                top  : 0,
                right: 0,
                child: GestureDetector(
                  onTap: () => retorno(),
                  child: Icon(
                    Icons.arrow_circle_left,
                    size: sw(0.1, context),
                    color: miTheme.primary,
                  ),
                )
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget regresa() {
    return GestureDetector(
      onTap: () => setState(() => elEstado = ''),
      child: const Icon(
        Icons.arrow_back,
        color: Colors.white,
      )
    );
  }

  Widget quieroModificar(
    PickingsProvider hacer, BuildContext context, String quien) {
    return elEstado != '' ? Container() :
    GestureDetector(
      onTap: () {
        setState(() => elEstado = quien);
        if (quien == 'Picks') {
          setState(() {
            procesando = true;
            queProcesa = quien;
          });
          solicitarPicks().then((v){
            if (v.status == 'success') {
              hacer.guardaPicksPlaca(v.data!);
            } else {
              // ignore: use_build_context_synchronously
              mostrarAlerta('Hubo un error de conexión', context);
            }
          }).whenComplete((){
            setState(() {
              procesando = false;
              queProcesa = '';
            });
            if (picksPlaca.isEmpty) {
              setState(() => elEstado = '');
            }
          });
        } else if (quien == 'Inspección') {
          setState(() {
            procesando = false;
            queProcesa = '';
            elEstado   = '';
          });
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WebviewPage()));
        }
      },
      child: Container(
        width: sw(0.5, context),
        margin: EdgeInsets.only(bottom: sh(0.02, context)),
        padding: EdgeInsets.all(sw(0.02, context)),
        decoration: BoxDecoration(
          color: miTheme.white.withAlpha(150),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: miTheme.primary.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: Offset(0, sh(0.0025, context)),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(quien == 'Sesión' ? Icons.person : quien == 'Inspección' ? Icons.text_snippet : Icons.local_shipping),
            Text(
              ' ${quien == 'Picks' ? 'Pick' : quien}',
              style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: sh(0.03, context)
              ),
            ),
          ],
        ),
      ),
    );
  }

  void procesar(PickingsProvider hacer, context) async {
    elFoco.unfocus();
    final usu = infoUsuario.user!;
    final user = usu.rol == 'conductor' ? usu.placa! : usu.name!;

    await solicitarBancos().then((v){
      PickingsProvider().addInitInfo(v);
      calidadImgs      = v.calidadImgs ?? 50;
      iOSserverVersion = v.iOSversion!;
      serverVersion    = v.version!;
    });

    void reinicio() {
      setState(() {
        queProcesa = '';
        elEstado   = '';
        procesando = false;
        _controller.clear();
      });
    }

    await loginApi(user, _controller.text, usu.rol != 'conductor', context).then((v) async {
      if (v.status != 'success') {
        reinicio();
        mostrarAlerta('Datos incorrectos', context);
      } else {
        await hacer.guardaInfoUser(v).whenComplete(() {
          reinicio();
          solicitarBancos().then((b) {
            setState (() => procesando = false);
            if (b.version != appVersion) {
              voyUpdate(b);
            } else {
              retorno();
            }
          });
        });
      }
    });
  }

  void retorno() => Navigator.of(context).pop();

  void voyUpdate(Bancos v) {
    final platform = PickingsProvider().soyIOS(context);
    Navigator.push(context,MaterialPageRoute(
      builder: (context) => UpgradeAppPage(
        url: platform ? v.upgradeIos! : v.upgradeAndroid!
      )
    ));
  }

  void buscarFactus(String data, PickingsProvider hacer) {
    pideFactus(data).then((v) {
      // print('+++ ${v.status}');
      if (v.status != 'success') {
        // ignore: use_build_context_synchronously
        mostrarAlerta('Hubo un error de conexión', context);
      } else {
        setState(() => quieroFactus = true);
        hacer.factusCorregir(v);
      }
    }).whenComplete((){
      if (factusEditar.isNotEmpty && quieroFactus) {
        final pick = factusEditar.first.uHBTCodAlistamient!;
        setState(() => queProcesa = 'detalles $pick');
        buscarDetas(data, hacer);
      } else {
        setState((){
          hacer.limpiaCorregir();
          procesando = false;
          queProcesa = '';
        });
      }
    });
  }

  void buscarDetas(String data, PickingsProvider hacer) {
    pideDetas(data).then((v){
      if (v.status != 'success') {
        // ignore: use_build_context_synchronously
        mostrarAlerta('Hubo un error de conexión', context);
      } else {
        hacer.detasCorregir(v);
      }
    }).whenComplete((){
      if (detasEditar.isNotEmpty) {
        final pick = detasEditar.first.uHBTCodAlistamient!;
        setState(() => queProcesa = 'reenviados $pick');
        buscarReens(data, hacer);
      } else {
        hacer.limpiaCorregir();
        setState((){
          procesando = false;
          queProcesa = '';
        });
      }
    });
  }

  void buscarReens(String data, PickingsProvider hacer) {
    pideReens(data).then((v){
      if (v.status != 'success') {
        // ignore: use_build_context_synchronously
        mostrarAlerta('Hubo un error de conexión', context);
      } else {
        if (v.reens!.isEmpty) {
          setState(() => sinReens = true);
        } else {
          hacer.reensCorregir(v);
        }
      }
    }).whenComplete((){
      if (reensEditar.isNotEmpty ) {
        final pick = detasEditar.first.uHBTCodAlistamient!;
        setState(() => queProcesa = 'reenviados $pick');
        buscarDetasReens(data, hacer);
      } else {
        if (sinReens) {
          setState(() => queProcesa = 'comprobantes $data');
          buscarVouch(data, hacer);
        } else {
          setState(() {
            procesando = false;
            queProcesa = '';
          });
          hacer.limpiaCorregir();
        }
      }
    });
  }

  void buscarDetasReens(String data, PickingsProvider hacer) {
    pideDetasReens(data).then((v){
      if (v.status != 'success') {
        // ignore: use_build_context_synchronously
        mostrarAlerta('Hubo un error de conexión', context);
      } else {
        hacer.detasReensCorregir(v);
      }
    }).whenComplete((){
      if (detasReensEditar.isNotEmpty) {
        buscarVouch(data, hacer);
      } else {
        setState(() {
          procesando = false;
          queProcesa = '';
        });
        hacer.limpiaCorregir();
      }
    });
  }

  void buscarVouch(String data, PickingsProvider hacer) {
    pideVouch(data).then((v){
      if (v.status != 'success') {
        // ignore: use_build_context_synchronously
        mostrarAlerta('Hubo un error de conexión', context);
      } else {
        hacer.guardaVouch(v.comps!);
      }
    }).whenComplete((){
      pasoPagina();
    });
  }

  void pasoPagina() {
    setState(() {
      procesando = false;
      queProcesa = '';
      elEstado   = '';
    });
    PickingsProvider().estoyFiltrando('');
    Navigator.push(context,MaterialPageRoute(
      builder: (context) => const EditarPickView()
    ));
  }
}