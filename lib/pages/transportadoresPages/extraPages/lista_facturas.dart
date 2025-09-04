import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/models/lista_model.dart';
import 'package:contados_logistica/pages/transportadoresPages/lista_facturas_page.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/utils/int_format.dart';

Widget listaDeFacturas(String pick, BuildContext context) {
  final hacer = Provider.of<PickingsProvider>(context, listen: true);
  return ListView.builder(
    physics: const BouncingScrollPhysics(),
    itemCount: listaPickActual.length,
    itemBuilder: (BuildContext context, int index) {
      final pick  = listaPickActual[index];
      final devs = pick.detalle!.any((e) => e.quantity != e.limit);
      final pagado = pick.esBase! && pick.checked! && !pick.credito!;
      return GestureDetector(
        onTap: () {
          hacer
          ..cambiar(false)
          ..queFactura('${pick.docEntry!}|${pick.docNum!}')
          ..otrasFacturas(pick.cardCode!, pick.docNum!)
          ..esteDocEntry(pick.docEntry!)
          ..cambiaReenvia(false)
          ..modifyFiltroDetalles('')
          ;
          Navigator.push(context, MaterialPageRoute(builder: (context){
            return const FacturasPage();
          }));
        },
        child: Container(
          margin: EdgeInsets.only(
            top: sw(0.02, context),
            left: sw(0.02, context),
            right: sw(0.02, context),
            bottom: sw(index + 1 == listaPickActual.length ? 0.3 : 0.02, context)
          ),
          padding: EdgeInsets.all(sw(0.02, context)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: miTheme.light
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(sw(0.02, context)),
                alignment: Alignment.centerLeft,
                color: pick.checked! ? pick.prontoPago! ? miTheme.green : miTheme.lGreen : miTheme.fourth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Fact # ${pick.docNum}${pick.esBase! ? pick.groupNum != '11' ? '  -  crédito' : '  -  contado' : ''}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: miTheme.primary,
                        fontSize: sh(0.024, context)
                      ),
                    ),
                    pick.checked! ? Icon(
                      Icons.check_circle,
                      color: miTheme.primary,
                    ) : Container()
                  ],
                ),
              ),
              SizedBox(
                child: Text(
                  pick.cardName!.toUpperCase(),
                  maxLines: 1,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: miTheme.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: sh(0.025, context),
                    overflow: TextOverflow.ellipsis
                  ),
                ),
              ),
              Row(
                children: [
                  Text('Doc.: ${pick.cardCode!}  '),
                  pick.discPrcnt == '.00' ? Container() : descuSerk(pick, context),
                ],
              ),
              _BasicRow(
                valor: '\$${hacer.totalFactuConDescu(pick.docEntry!)}',
                titu: 'Valor Factura: '
              ),
              _BasicRow(valor: '\$${hacer.totalIvaFacturaIni(pick.docEntry!)}', titu: 'IVA Factura: '),
              _BasicRow(valor: '\$${hacer.totalIniFactura(pick.docEntry!)}', titu: 'Total Inicial Factura: '),
              !devs ? Container() :
              Divider(thickness: sw(0.005, context),),
              !devs ? Container() :
              GestureDetector(
                onTap: () {
                  hacer.verDevs(!pick.queDevs!, pick.docEntry!);
                },
                child: _BasicRow(
                  valor: '\$${hacer.totalDetasPendconDescu(pick.docEntry!)}',
                  titu: '${!pick.queDevs! ? '→' : '↓'} Notas Crédi: '
                ),
              ),
              !pick.queDevs! ? Container() : 
              Container(
                width: double.infinity,
                alignment: Alignment.centerRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: hacer.estosDevs(pick.docEntry!),
                ),
              ),
              !pick.esBase! || !pick.credito! ? Container() :
              Divider(thickness: sw(0.005, context),),
              !pick.esBase! || !pick.credito! ? Container() :
              _BasicRow(
                valor: '\$${hacer.totalCredito(pick.docEntry!)}',
                titu: 'Crédito: '
              ),
              !pagado || !devs ? Container() :
              Divider(thickness: sw(0.005, context),),
              !pagado || !devs ? Container() :
              _BasicRow(
                valor: '\$${hacer.totalPagadoFactura(pick.docEntry!)}',
                titu: 'Subtotal: '
              ),
              !pagado || !pick.esBase! || hacer.totalDescuFactura(pick.docEntry!) <= 0 ? Container() :
              _BasicRow(
                valor: '\$${hacer.totalDescuFactura(pick.docEntry!)}',
                titu: 'Descuento: '
              ),
              !pagado || !devs || hacer.totalIvaFacturaActual(pick.docEntry!) <= 0 ? Container() :
              _BasicRow(
                valor: '\$${hacer.totalIvaFacturaActual(pick.docEntry!)}',
                titu: 'IVA: '
              ),
              !pick.checked! || pick.credito! ? Container() :
              Divider(thickness: sw(0.005, context), height: sh(0.01, context),),
              !pick.checked! || pick.credito! ? Container() :
              Divider(thickness: sw(0.005, context), height: sh(0.01, context),),
              !pick.checked! || pick.credito! ? Container() :
              _BasicRow(
                valor: '\$${hacer.totalFacturaActuConPronto(pick.docEntry!)}',
                titu: 'Cobrado: '
              ),
            ],
          ),
        ),
      );
    }
  );
}

class _BasicRow extends StatelessWidget {
  const _BasicRow({
    required this.valor,
    required this.titu,
  });

  final String valor;
  final String titu;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(titu),
        SizedBox(
          width: sw(0.5, context),
          child: Text(
            '${titu.contains('Descuento') ? '- ' : ''}${valor.formatDecimal()}',
            style: _style(context),
            textAlign: TextAlign.end,
          ),
        )
      ],
    );
  }
}

TextStyle _style (BuildContext context) {
  return TextStyle(
    fontSize: sh(0.03, context),
    fontWeight: FontWeight.bold,
    color: miTheme.primary
  );
}

Widget descuSerk(Data pick, BuildContext context) {
  return Row(
    children: [
      const Text('- Serkapp: -'),
      Text('${pick.discPrcnt!}%',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: miTheme.primary
        )
      ),
    ],
  );
}

