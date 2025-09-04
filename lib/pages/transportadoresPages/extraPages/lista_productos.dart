import 'package:contados_logistica/models/lista_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:contados_logistica/utils/int_format.dart';

Widget listaDeProductos(BuildContext context) {
  final hacer = Provider.of<PickingsProvider>(context, listen: true);

  return ListView.builder(
    physics: const BouncingScrollPhysics(),
    itemCount: productosActual.length,
    padding: EdgeInsets.only(bottom: sh(0.2, context)),
    itemBuilder: (BuildContext context, int index) {
      final pro  = productosActual[index];
      final subT = hacer.totalProduct2(pro.itemCode!);
      final totalIni = hacer.totalIniProduct(pro.itemCode!);
      final descuentoIni = hacer.valorDescuPro(pro);
      final totalActual = hacer.totalActualProduct(pro.itemCode!);
      final ivaIni = hacer.valorIvaPro(pro);
      final devo = int.parse(pro.limit!) - int.parse(pro.quantity!);
      final valorDev = hacer.valorDevuelto(pro);
      return Stack(
        children: [
          Container(
            margin: EdgeInsets.only(
              top: sw(0.02, context),
              left: sw(0.02, context),
              right: sw(0.02, context),
              bottom: index + 1 == productosActual.length ? sw(0.2, context) : sw(0.02, context)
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
                  color: miTheme.fourth,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        pro.itemCode!,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: miTheme.primary,
                          fontSize: sh(0.025, context)
                        ),
                      ),
                      SizedBox(
                        width: sw(0.4, context),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                preguntaProcede() ? null :
                                hacer.alteraCantidad(pro, -1);
                              },
                              child: Icon(
                                Icons.remove_circle,
                                size: sw(0.1, context),
                                color: pro.quantity == '0' ? miTheme.secundary: miTheme.primary
                              ),
                            ),
                            editandoCantidad == pro.itemCode && factActu.split('|')[0] == pro.docEntry ?
                            SizedBox(
                              width: sw(0.15, context),
                              child: elTextField(context, hacer, pro),
                            ) :
                            GestureDetector(
                              onTap: () {
                                if (hacer.soyIOS(context)) {
                                  showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Ingresar cantidad'),
                                      content: elTextField(context, hacer, pro),
                                      actions: [
                                        TextButton(onPressed: () {
                                          editandoCantidadController.clear();
                                          Navigator.of(context).pop();
                                        }, child: const Text('Cancelar')),
                                        FilledButton(onPressed: () {
                                          FocusNode().dispose();
                                          hacer.setCantidad(pro, editandoCantidadController.value.text);
                                          Navigator.of(context).pop();
                                          editandoCantidadController.clear();
                                        }, child: const Text('Aceptar'))
                                      ],
                                      
                                    )
                                  );
                                } else {
                                  hacer.setEditandoCantidad(pro.itemCode!);
                                }
                              },
                              child: Container(
                                width: sw(0.15, context),
                                color: Colors.transparent,
                                alignment: Alignment.center,
                                child: Text(
                                  pro.quantity!,
                                  style: TextStyle(
                                    fontSize: sh(0.025, context),
                                    color: miTheme.primary
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                preguntaProcede() ? null :
                                hacer.alteraCantidad(pro, 1);
                              },
                              child: Icon(
                                Icons.add_circle,
                                size: sw(0.1, context),
                                color: pro.limit == pro.quantity ? miTheme.secundary: miTheme.primary
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: GestureDetector(
                    onTap: () {
                      if (pro.dscription!.toUpperCase().startsWith('CBO') && losCombos.any((e) => e.idCombo == pro.itemCode)) {
                        hacer.muestroCombo(pro);
                      }
                    },
                    child: Text(
                      pro.dscription!.toUpperCase(),
                      maxLines: 3,
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: miTheme.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: sh(0.025, context),
                      ),
                    ),
                  ),
                ),
                pro.muestra! ? Column(
                  children: estosItems(pro.itemCode!, int.parse(pro.quantity!), context),
                ) :
                pro.gTotal == pro.subTotal ? Container() :
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text('Valor Inicial: '),
                    SizedBox(
                      width: sw(0.5, context),
                      child: Text(
                        totalIni,
                        style: _style(context),
                        textAlign: TextAlign.end,
                      ),
                    )
                  ],
                ),
                pro.gTotal == pro.subTotal ? Container() :
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('Devuelve $devo: '),
                    SizedBox(
                      width: sw(0.5, context),
                      child: Text(
                        '-\$$valorDev'.formatDecimal(),
                        style: _style2(context),
                        textAlign: TextAlign.end,
                      ),
                    )
                  ],
                ),
                pro.quantity == '0' || !muestraDetallado ? Container() :
                Divider(thickness: sw(0.005, context),),
                pro.quantity == '0' || !muestraDetallado ? Container() :
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text('Valor: '),
                    SizedBox(
                      width: sw(0.5, context),
                      child: Text(
                        totalActual,
                        style: _style(context),
                        textAlign: TextAlign.end,
                      ),
                    )
                  ],
                ),
                pro.quantity == '0' || descuentoIni == '\$0' || !muestraDetallado ? Container() :
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text('Descuento: '),
                    SizedBox(
                      width: sw(0.5, context),
                      child: Text(
                        '-$descuentoIni',
                        style: _style(context),
                        textAlign: TextAlign.end,
                      ),
                    )
                  ],
                ),
                pro.quantity == '0' || ivaIni == '\$0' || !muestraDetallado ? Container() :
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text('IVA: '),
                    SizedBox(
                      width: sw(0.5, context),
                      child: Text(
                        ivaIni,
                        style: _style(context),
                        textAlign: TextAlign.end,
                      ),
                    )
                  ],
                ),
                
                Divider(thickness: sw(0.005, context),),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text('SubTotal: '),
                    SizedBox(
                      width: sw(0.5, context),
                      child: Text(
                        subT,
                        style: _style(context),
                        textAlign: TextAlign.end,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: sh(0.075, context),
            right: 0,
            child: GestureDetector(
              onTap: () => hacer.detalleEnCero(pro.itemCode!),
              child: Icon(
                pro.quantity! == '0' ? Icons.change_circle_rounded : Icons.delete,
                color: miTheme.secundary,
              ),
            ),
          ),
        ]
      );
    }
  );
}

TextStyle _style (BuildContext context) {
  return TextStyle(
    fontSize: sh(0.03, context),
    fontWeight: FontWeight.bold,
    color: miTheme.primary
  );
}

TextStyle _style2 (BuildContext context) {
  return TextStyle(
    fontSize: sh(0.03, context),
    fontWeight: FontWeight.bold,
    color: miTheme.red
  );
}

List<Widget> estosItems(String idCombo, int cant, BuildContext context) {
  final combo = losCombos.firstWhere((e) => e.idCombo == idCombo).items!;
  var estos = <Widget>[];
  for (final co in combo) {
    final canti = int.parse(co.quantity!) * cant;
    estos.add(Container(
      margin: EdgeInsets.only(
        top: sh(0.01, context),
        bottom: sh(0.01, context)
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: sw(0.15, context),
            child: Text(co.code!),
          ),
          SizedBox(
            width: sw(0.5, context),
            child: Text(co.item!),
          ),
          SizedBox(
            width: sw(0.1, context),
            child: Text('$canti'),
          ),
        ],
      ),
    ));
  }
  return estos;
}

Widget elTextField(BuildContext context, PickingsProvider hacer, Detalle pro) {
  return TextField(
    controller: editandoCantidadController,
    autofocus: true,
    textAlign: TextAlign.center,
    keyboardType: TextInputType.number,
    textInputAction: TextInputAction.done,
    onTapOutside: (p){      
      if (p.down) {
        if (Theme.of(context).platform == TargetPlatform.android) {
          FocusNode().dispose();
          hacer.setEditandoCantidad('');
        }
      }
    },
    onEditingComplete: () {
      FocusNode().dispose();
      hacer.setCantidad(pro, editandoCantidadController.value.text);
      hacer.setEditandoCantidad('');
    },
    style: TextStyle(
      fontSize: sh(0.025, context)
    ),
    decoration: InputDecoration(
      border: InputBorder.none,
      hintText: '${pro.quantity}'
    ),
  );
}


bool preguntaProcede() => seguro == factActu.split('|')[1];