import 'package:flutter/material.dart';
import 'package:contados_logistica/functions/conectar_api.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/loading_page.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/widgets/circular.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

Widget salida(BuildContext context, PickingsProvider hacer) {
  return GestureDetector(
    onTap: () {
      // print(infoUsuario.user!.sede);
      hacer.piensaSalir(true);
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
      child: Icon(Icons.logout, color: miTheme.white,),
    ),
  );
}

Widget regresa(BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.of(context).pop();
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
      child: Icon(Icons.reply_sharp, color: miTheme.white,),
    ),
  );
}

Widget muestraSalir(BuildContext context, InternetConnectionStatus connected, PickingsProvider hacer){
  return saliendo ? cPro(true) : Container(
    height: sh(1, context),
    width: sw(1, context),
    color: miTheme.white.withAlpha(235),
    child: Center(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: sw(0.02, context)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: sh(0.2, context),),
            Divider(
              thickness: sw(0.02, context),
              color: miTheme.third,
            ),
            SizedBox(height: sh(0.02, context)),
            Text(
              'Si desconecta el usuario se eliminará toda la información',
              style: TextStyle(
                fontSize: sh(0.03, context),
                fontWeight: FontWeight.bold,
                color: miTheme.primary
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: sh(0.03, context)),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    hacer.cambiaSaliendo(false);
                    hacer.piensaSalir(false);
                  },
                  child: Container(
                    padding: EdgeInsets.all(sw(0.02, context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: miTheme.light
                    ),
                    child: const Text('Cancelar'),
                  ),
                ),
                SizedBox(width: sw(0.02, context),),
                GestureDetector(
                  onTap: () {
                    if (context.mounted) {
                      final wifi = connected == InternetConnectionStatus.connected;
                      hacer.cambiaSaliendo(true);
                      wifi ? logoutApi() : null;
                      hacer.limpiarTodo().then((value) {
                        // ignore: use_build_context_synchronously
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoadingPage()));
                        hacer.piensaSalir(false);
                        hacer.cambiaSaliendo(false);
                      });
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.all(sw(0.02, context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: miTheme.light
                    ),
                    child: const Text('Salir'),
                  ),
                ),
              ],
            ),
            Divider(
              thickness: sw(0.02, context),
              color: miTheme.third,
            ),
          ],
        ),
      ),
    ),
  );
}