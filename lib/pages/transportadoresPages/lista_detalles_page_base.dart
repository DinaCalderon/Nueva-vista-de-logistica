import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/transportadoresPages/widgets/encabezado_transport.dart';
import 'package:contados_logistica/pages/transportadoresPages/extraPages/lista_facturas.dart';
import 'package:contados_logistica/pages/widgets/filtro.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/utils/int_format.dart';

class DetallesPageBase extends StatelessWidget {
  const DetallesPageBase({super.key});

  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              margin: EdgeInsets.all(sw(0.02, context)),
              child: Stack(
                children: [
                  Column(
                    children: [
                      encabezadoTransport('Facturas cargue $pickActu', context),
                      SizedBox(height: sh(0.025, context),),
                      Expanded(
                        child: listaDeFacturas(pickActu, context),
                      )
                    ],
                  ),
                  Positioned(
                    top: sh(0.06, context),
                    right: 0,
                    child: filtro(context),
                  ),
                  Positioned(
                    bottom: sw(0.02, context),
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(sw(0.02, context)),
                      decoration: BoxDecoration(
                        color: miTheme.primary,
                        borderRadius: BorderRadius.circular(sw(0.01, context)),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Ya cobrado:',
                            style: TextStyle(
                              fontSize: sh(0.015, context),
                              color: miTheme.third
                            ),
                          ),
                          SizedBox(
                            width: sw(0.5, context),
                            child: Text(
                              '\$${hacer.totalActualPick (pickActu)}'.formatDecimal(),
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                fontSize: sh(0.03, context),
                                fontWeight: FontWeight.bold,
                                color: miTheme.light
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ),
                ]
              ),
            ),
          ]
        ),
      )
    );
  }
}