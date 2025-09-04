import 'dart:async';

import 'package:contados_logistica/pages/loading_page.dart';
import 'package:contados_logistica/pages/transportadoresPages/widgets/boton_basico.dart';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/utils/the_theme.dart';

class UpgradeAppPage extends StatelessWidget {
  const UpgradeAppPage({super.key, required this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    final connected = Provider.of<InternetConnectionStatus>(context);
    final wifi = connected ==  InternetConnectionStatus.connected;
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Container(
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
                      'Buscar nueva versión del app',
                      style: TextStyle(
                        fontSize: sh(0.03, context),
                        fontWeight: FontWeight.bold
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => const LoadingPage()
                          )),
                          child: botonBasico2('Regresar', context),
                        ),
                        SizedBox(width: sw(0.05, context),),
                        GestureDetector(
                          onTap: () async {
                            !wifi ? mostrarAlerta('Fallo de conexión', context) :
                            await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication).whenComplete(() {
                                Timer(const Duration(milliseconds: 300), (){
                                  Navigator.of(context).popUntil((route) => route.isFirst);
                                });
                              }
                            );
                          },
                          child: botonBasico2(' Descargar ', context),
                        ),
                      ],
                    ),
                  ],
                )
              )
            ),
          )
        )
      )
    );
  }
}
