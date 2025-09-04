import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/widgets/logout_button.dart';
import 'package:contados_logistica/pages/widgets/relog_button.dart';
import 'package:contados_logistica/pages/widgets/upgrade_version.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

class MainPageLogistica extends StatelessWidget {
  const MainPageLogistica({super.key});

  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    final connected = Provider.of<InternetConnectionStatus>(context);
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(sw(0.02, context)),
          child: preguntaSale ?
          muestraSalir(context, connected, hacer) :
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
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
              Stack(
                children: [
                  Expanded(
                    child: Container()
                  ),
                  Positioned(
                    right: sh(0.02, context),
                    bottom: sh(0.02, context),
                    child: GestureDetector(
                      onTap: () {
                        // print(boxUser.get('token'));
                        // hacer.cambiar(true);
                        // setState(() => revisarPicks = true);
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
                ],
              )
            ],
          ),
        ),
      )
    );
  }
}