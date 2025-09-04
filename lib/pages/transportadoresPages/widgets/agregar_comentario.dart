import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';

Future<String> responderFaltante(BuildContext context) async {
  Future.delayed(const Duration(milliseconds: 300));
  final controller = TextEditingController();
  
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context){
      final hacer = Provider.of<PickingsProvider>(context, listen: true);
      return AlertDialog(
        insetPadding: EdgeInsets.all(sw(0.01, context)),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0))
        ),
        title: Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: miTheme.fourth,
            borderRadius: BorderRadius.circular(40.0)
          ),
          child: Text(
            'El producto ${productSelect.dscription} NO fue entregado, elija una razón',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: sh(0.018, context),
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        content: SizedBox(
          height: sh(0.3, context),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Filtrar: '),
                  SizedBox(
                    width: sw(0.5, context),
                    height: sh(0.1, context),
                    child: TextField(
                      controller: controller,
                      keyboardType: TextInputType.text,
                      decoration: const InputDecoration(hintText:'Ej. 1, 2... demora...'),
                      onChanged: (v) => hacer.listaComentarios(v),
                    ),
                  ),
                  !hacer.muchosDevos() ? Container() :
                  GestureDetector(
                    child: Row(
                      children: [
                        Checkbox(
                          value: conTodas,
                          onChanged: (a) => hacer.cambiaConTodas(a!),
                        ),
                        const Text('Todos'),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: sh(0.2, context),
                width: sw(0.9, context),
                child: Stack(
                  children: [
                    ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: listaComentaTmp.length,
                      itemBuilder: (BuildContext context, int index) {
                        final coment = listaComentaTmp[index];
                        final razon  = listaComentaTmp[index][1].split('|')[1];
                        return GestureDetector(
                          onTap: () {
                            hacer.editaComenta(coment[1]);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: sh(0.01, context)),
                            margin: EdgeInsets.symmetric(vertical: sw(0.01, context)),
                            color: razonFaltante == coment[1] ? miTheme.lGreen : index.isOdd ? miTheme.fourth : miTheme.white,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: sw(0.1, context),
                                  // height: sw(0.1, context),
                                  child: Text(
                                    coment[0].toString(),
                                    textAlign: TextAlign.right,
                                  ),
                                ),
                                SizedBox(width: sw(0.03, context),),
                                SizedBox(
                                  width: sw(0.6, context),
                                  // height: sw(0.1, context),
                                  child: Text(
                                    razon,
                                    maxLines: 2,
                                  )
                                )
                              ],
                            )
                          ),
                        );
                      }
                    ),
                      Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.keyboard_arrow_up,
                          size: sw(0.05, context),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          size: sw(0.05, context),
                        ),
                      ],
                    )
                  ]
                ),
              ),
            ]
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: (){
              hacer
              ..editaComenta('')
              ..cancelaCometarios(true)
              ..agregaReenvia(false)
              ..cambiar(false)
              ..setCancela(true)
              ;
              controller.clear();
              Navigator.of(context).pop();
            },
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: (){
              if (razonFaltante != '') {
                if (razonFaltante.contains('REENVÍO')) {
                  hacer.activoReenv(true);
                }
                Navigator.of(context).pop();
              } else {
                controller.clear();
                mostrarAlerta('Es necesario escoger una razón', context);
              }
            },
            child: const Text('¡Ok!'),
          ),
        ],
      );
    }
  );
  return razonFaltante;
}