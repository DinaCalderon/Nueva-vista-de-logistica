import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/transportadoresPages/comprobantesPage/widgets/un_comprobante.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:flutter/material.dart';
// import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

class VistaPrincipalVouch extends StatelessWidget {
  const VistaPrincipalVouch({super.key});

  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    // final connected = Provider.of<InternetConnectionStatus>(context) == InternetConnectionStatus.connected;
    return estosComprobantes.isEmpty ?
    Center(
      child: GestureDetector(
        onTap: () {
          hacer.quiereAgregarVoucher(null);
          hacer.guardaDatoVouch('fecha', hacer.fechaFinal(false));
          hacer.resetDiasAtras();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: sh(0.15, context),),
            Icon(
              Icons.no_sim_outlined,
              size: sh(0.2, context),
              color: miTheme.fourth,
            ),
            Text(
              'Sin comprobantes agregados',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: miTheme.fourth,
                fontSize: sh(0.03, context)
              ),
            )
          ]
        ),
      ) 
    ) :
    ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: estosComprobantes.length,
      padding: EdgeInsets.only(bottom: sh(0.1, context)),
      itemBuilder: (BuildContext context, int index) {
        final vou  = estosComprobantes[index];
        return UnComprobante(vou: vou);
      }
    );
  }
}