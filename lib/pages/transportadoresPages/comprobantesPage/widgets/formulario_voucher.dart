import 'dart:io';

import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/functions/sync_pickings.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/int_format.dart';
import 'package:contados_logistica/utils/the_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class FormularioVoucher extends StatefulWidget {
  const FormularioVoucher({super.key});

  @override
  State<FormularioVoucher> createState() => _FormularioVoucherState();
}

class _FormularioVoucherState extends State<FormularioVoucher> {

  late TextEditingController refText;
  late TextEditingController valorText;
  late TextEditingController comentaText;
  late TextEditingController notaText;
  late FocusNode refNode;
  late FocusNode valorNode;
  late FocusNode comentaNode;
  late FocusNode notaNode;

  @override
  void initState() {
    super.initState();
    refText     = TextEditingController(text: tempVoucher.numero);
    valorText   = TextEditingController(text: tempVoucher.valor);
    comentaText = TextEditingController(text: tempVoucher.observaciones);
    notaText    = TextEditingController(text: tempVoucher.observaciones);
    refNode     = FocusNode();
    valorNode   = FocusNode();
    comentaNode = FocusNode();
    notaNode    = FocusNode();
  }

  @override
  void dispose() {
    refNode.dispose();
    valorNode.dispose();
    comentaNode.dispose();
    notaNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hacer = Provider.of<PickingsProvider>(context, listen: true);
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        Container(
          width: sw(0.6, context),
          margin: EdgeInsets.only(bottom: sh(0.02, context)),
          child: DropdownMenu(
            dropdownMenuEntries: dropBancos,
            initialSelection: tempVoucher.original != null ? tempVoucher.banco : null,
            onSelected: (value) {
              hacer.actualizaDataVouch('banco', value!);
              if (tempVoucher.banco == 'Efectivo') {
                valorNode.requestFocus();
              } else if (tempVoucher.banco == 'Nota Crédito') {
                tempVoucher.valor = '';
                tempVoucher.numero = '';
                refText.clear();
                valorText.clear();
                hacer.setDocuNota('');
                refNode.requestFocus();
              } else {
                refNode.requestFocus();
              }
            },
            hintText: tempVoucher.banco ?? 'Elegir banco',
            enableSearch: false,
            enableFilter: false,
            menuHeight: sh(0.3, context),
          )
        ),
        !hacer.esNota() ? Container() :
        TextField(
          controller: notaText,
          focusNode: notaNode,
          keyboardType: TextInputType.text,
          onChanged: (value) {
            hacer.modificaNotaDrop(value);
          },
          onTap: () {
            notaNode.requestFocus();
            setState(() {});
          },
          style: TextStyle(
            fontSize: sh(0.025, context),
            color: miTheme.primary
          ),
          decoration: InputDecoration(
            hintText:'Filtra Documentos',
            filled: true,
            fillColor: miTheme.fourth.withAlpha(100),
            disabledBorder : InputBorder.none,
            border         : const OutlineInputBorder(
              borderSide : BorderSide.none
            ),
          ),
        ),
        SizedBox(height: sw(0.02, context),),
        !hacer.esNota() ? Container() :
        Container(
          width: sw(0.6, context),
          margin: EdgeInsets.only(bottom: sh(0.02, context)),
          child: DropdownMenu(
            dropdownMenuEntries: dropDocusTemp,
            initialSelection: null,
            onSelected: (value) {
              hacer.setDocuNota(value!);
              refNode.requestFocus();
            },
            hintText: docuNota == '' ? 'Documento' : docuNota,
            enableSearch: false,
            enableFilter: false,
            menuHeight: sh(0.3, context),
          )
        ),
        hacer.esEfectivo() ? Container() :
        Container(
          width: sw(0.6, context),
          margin: EdgeInsets.only(bottom: sh(0.02, context)),
          child: Stack(
            children: [
              TextField(
                controller: refText,
                focusNode: refNode,
                keyboardType: TextInputType.text,
                onChanged: (value) {
                  hacer.actualizaDataVouch('numero', value.replaceAll(' ', ''));
                },
                onTap: () {
                  refNode.requestFocus();
                  setState(() {});
                },
                onEditingComplete: () => guardoNumero(),
                style: TextStyle(
                  fontSize: sh(0.025, context),
                  color: miTheme.primary
                ),
                decoration: InputDecoration(
                  hintText:'# de Aprobado',
                  filled: true,
                  fillColor: miTheme.fourth.withAlpha(100),
                  disabledBorder : InputBorder.none,
                  border         : const OutlineInputBorder(
                    borderSide : BorderSide.none
                  ),
                ),
              ),
              !(hacer.soyIOS(context) && refNode.hasFocus && hacer.esNota()) ? Container() :
              Positioned(
                right: sw(0.02, context),
                top: sh(0.02, context),
                child: GestureDetector(
                  onTap: () => guardoNumero(),
                  child: Container(
                    padding: EdgeInsets.all(sw(0.01, context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(sh(0.05, context)),
                      color: miTheme.primary
                    ),
                    child: Icon(
                      Icons.subdirectory_arrow_left_sharp,
                      color: miTheme.white,
                    ),
                  )
                )
              )
            ],
          ),
        ),
        hacer.esNota() ? Container() :
        Container(
          width: sw(0.6, context),
          margin: EdgeInsets.only(bottom: sh(0.02, context)),
          alignment: Alignment.centerLeft,
          child: Stack(
            children: [
              TextField(
                controller: valorText,
                focusNode: valorNode,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  hacer.actualizaDataVouch('valor', value);
                },
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                  FilteringTextInputFormatter.deny(RegExp('[-.,?¿!¡+*~¨`´=¬|°_ &%\$#(){[:;]}]')),
                  FilteringTextInputFormatter.deny(RegExp('[a-zA-Z]')),

                ],
                onEditingComplete: () {
                  revisaValor();
                },
                onTap: () {
                  valorNode.requestFocus();
                  setState(() {});
                },
                style: TextStyle(
                  fontSize: sh(0.025, context),
                  color: miTheme.primary
                ),
                decoration: InputDecoration(
                  hintText:'Valor',
                  filled: true,
                  fillColor: miTheme.fourth.withAlpha(100),
                  disabledBorder : InputBorder.none,
                  border         : const OutlineInputBorder(
                    borderSide : BorderSide.none
                  ),
                ),
              ),
              valorText.value.text == '' ? Container() :
              GestureDetector(
                onTap: () {
                  valorNode.requestFocus();
                  setState(() {});
                },
                onLongPress: () {
                  valorText.clear();
                  hacer.actualizaDataVouch('valor', '');
                  setState(() {});
                  valorNode.requestFocus();
                },
                child: Container(
                  width: double.infinity,
                  color: miTheme.fourth,
                  padding: EdgeInsets.all(sh(0.015, context)),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '\$${valorText.value.text}'.formatDecimal(),
                    style: TextStyle(
                      fontSize: sh(0.03, context),
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
              hacer.soyIOS(context) && valorNode.hasFocus ?
              Positioned(
                right: sw(0.02, context),
                top: sh(0.02, context),
                child: GestureDetector(
                  onTap: () => revisaValor(),
                  child: Container(
                    padding: EdgeInsets.all(sw(0.01, context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(sh(0.05, context)),
                      color: miTheme.primary
                    ),
                    child: Icon(
                      Icons.subdirectory_arrow_left_sharp,
                      color: miTheme.white,
                    ),
                  )
                )
              ) : Container()
            ],
          )
        ),
        Container(
          width: sw(0.6, context),
          margin: EdgeInsets.only(bottom: sh(0.02, context)),
          child: TextField(
            controller: comentaText,
            focusNode: comentaNode,
            onTap: () {
              comentaNode.requestFocus();
              setState(() {});
            },
            onChanged: (value) {
              if (tempVoucher.original != null) {
                hacer.actualizaDataVouch('observaciones', value);
              } else {
                hacer.guardaDatoVouch('observaciones', value);                                        
              }
            },
            onEditingComplete: () => comentaNode.unfocus(),
            style: TextStyle(
              fontSize: sh(0.025, context),
              color: miTheme.primary
            ),
            decoration: InputDecoration(
              hintText:'Observación',
              filled: true,
              fillColor: miTheme.fourth.withAlpha(100),
              disabledBorder : InputBorder.none,
              border : const OutlineInputBorder(
                borderSide : BorderSide.none
              ),
            ),
          ),
        ),
        hacer.esNota() ? Container() :
        hacer.esEfectivo() ? Container() :
        Container(
          width: sw(0.6, context),
          margin: EdgeInsets.only(bottom: sh(0.02, context)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  diasAtras >= 0 && diasAtras < 10 ?
                  hacer.cambiarDias(true) :
                  null;
                  tempVoucher.original != null ?
                  hacer.actualizaDataVouch('fecha', hacer.fechaFinal(true)) : null;
                },
                child: Icon(
                  Icons.remove_circle,
                  color: diasAtras >= 0 && diasAtras < 10 ? miTheme.mid : miTheme.third,
                  size: sh(0.04, context),
                ),
              ),
              SizedBox(
                width: sw(0.3, context),
                child: Text(
                  hacer.fechaFinal(true),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: sh(0.02, context),
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  diasAtras <= 10 && diasAtras > 0 ?
                  hacer.cambiarDias(false) :
                  null;
                  tempVoucher.original != null ?
                  hacer.actualizaDataVouch('fecha', hacer.fechaFinal(true)) : null;
                },
                child: Icon(
                  Icons.add_circle,
                  color: diasAtras <= 10 && diasAtras > 0 ? miTheme.mid : miTheme.third,
                  size: sh(0.04, context),
                ),
              ),
            ],
          )
        ),
        cargando && hacer.esNota() ? Center(child: CircularProgressIndicator(strokeWidth: 2,)) :
        !hacer.esNota() ? Container() :
        Center(
          child: cargando ? Container() :
          GestureDetector(
            onTap: () {
              if (![null, ''].contains(tempVoucher.valor)) {
                basicAlert(context, 'Atención', 'Ya existe un valor de Nota Crédito, ¿quiere volver a revisar?', (){
                  hacer.cambiar(true);
                  hacer.defineNumero(context, refNode, valorNode).whenComplete(()=>setState(() {}));
                });
              } else {
                hacer.cambiar(true);
                hacer.defineNumero(context, refNode, valorNode).whenComplete(()=>setState(() {}));
              }
            },
            child: Text(
              [null, ''].contains(tempVoucher.valor) ? '🔎 Verificar Nota' : '\$${tempVoucher.valor!.formatDecimal()}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: sh(0.025, context)
              ),
            ),
          ),
        ),
        !hacer.esEfectivo() || hacer.esNota() ? Container() :
        Center(
          child: cargando ? Container() :
          Column(
            children: [
              Text(
                'El monto máximo permitido en efectivo es de \$${'${topeCash - hacer.todoCash(tempVoucher.original ?? '')}'.formatDecimal()}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sh(0.02, context),
                  fontWeight: FontWeight.bold
                ),
              ),
              GestureDetector(
                onTap: () {
                  hacer.cambiar(true);
                  verificarTope(hacer, context);
                },
                child: Padding(
                  padding: EdgeInsets.only(top: sw(0.02, context)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Verificar Monto ',
                        style: TextStyle(
                          color: miTheme.primary,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      Icon(
                        Icons.settings_backup_restore_rounded,
                        color: miTheme.primary,
                        size: sw(0.05, context),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        hacer.esNota() ? Container() :
        hacer.esEfectivo() ? Container() :
        SizedBox(
          width: sw(0.6, context),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  hacer.laImagen('camara').then((v) => tempVoucher.original != null ? 
                  hacer.actualizaDataVouch('imagen', laImage!.path.split('/').last) :
                  hacer.guardaDatoVouch('imagen', laImage!.path.split('/').last));
                },
                child: Icon(
                  Icons.camera_alt,
                  color: [null, ''].contains(tempVoucher.imagen) ? miTheme.primary : miTheme.third,
                  size: sw(0.1, context),
                ),
              ),
              GestureDetector(
                onTap: () {
                  hacer.laImagen('galery').then((v) => tempVoucher.original != null ? 
                  hacer.actualizaDataVouch('imagen', laImage!.path.split('/').last) :
                  hacer.guardaDatoVouch('imagen', laImage!.path.split('/').last));
                },
                child: Icon(
                  Icons.photo_camera_back_rounded,
                  color: [null, ''].contains(tempVoucher.imagen) ? miTheme.primary : miTheme.third,
                  size: sw(0.1, context),
                ),
              ),
            ],
          ),
        ),
        hacer.esNota() ? Container() :
        hacer.esEfectivo() ? Container() :
        laImage == null ? tempVoucher.imagen != null ?
        FadeInImage.assetNetwork(
          image: tempVoucher.imagen!,
          height: sh(0.6, context),
          fit: BoxFit.fitHeight,
          placeholder: 'assets/imgs/loading.gif',
          placeholderScale: 10,
          imageErrorBuilder: (context,  exception, stackTrace) {
            return Image.asset(
              'assets/imgs/404.png',
              fit: BoxFit.fitWidth,
            );
          },
        ) : SizedBox(height: sh(0.6, context)) :
        Center(
          child: Image.file (
            File(laImage!.path),
            height: sh(0.6, context),
            fit: BoxFit.fitHeight,
          ),
        ),
        SizedBox(height: sh(0.2, context),),
      ],
    );
  }

  void guardoNumero() {
    final hacer = Provider.of<PickingsProvider>(context, listen: false);

    void ejecuta() {
      hacer.cambiar(true);
      hacer.defineNumero(context, refNode, valorNode);
    }

    void reviso() {

      final cNum = tempVoucher.numero;

      if (estosComprobantes.any((e) => e.numero == (hacer.esNota() ? 'NC$cNum' : cNum))) {
        mostrarAlerta('Número de comprobante ya registrado', context);
      } else {
        ejecuta();
      }
    }

    if ([null, ''].contains(tempVoucher.numero)) {
      mostrarAlerta('Debe definir un número de ${hacer.esNota() ? 'Nota Crédito' : 'comprobante'}', context);
    } else {
      if (tempVoucher.original != null) {
        if (tempVoucher.original != tempVoucher.numero) {
          reviso();
        } else {
          ejecuta();
        }
      } else {
        reviso();
      }
    }
  }

  void revisaValor() {
    final hacer = Provider.of<PickingsProvider>(context, listen: false);
    final esCash = hacer.esEfectivo();

    void procesoCash() {
      if (!hacer.cuentaCash(tempVoucher.valor!, tempVoucher.original ?? '')) {
        mostrarAlerta('Supera el monto en efectivo permitido', context);
      } else if (
        (
          int.parse(tempVoucher.valor!) +
          hacer.cuentaVouch(tempVoucher.original ?? hacer.fechaFinalExtendida())
        ) <= (pendientes ? hacer.totalVouchPendientes() : int.parse(hacer.totalPriceFact()))
      ) {
        comentaNode.requestFocus();
      } else {
        mostrarAlerta('Supera el valor requerido', context);
      }
    } 

    void procesoNormal() {
      if ([null, ''].contains(tempVoucher.numero)) {
        mostrarAlerta('Debe definir un número de aprobado', context);
      } else if (
        (
          int.parse(tempVoucher.valor!) +
          hacer.cuentaVouch(tempVoucher.original ?? tempVoucher.numero!)
        ) <= (pendientes ? hacer.totalVouchPendientes() : int.parse(hacer.totalPriceFact()))
      ) {
        comentaNode.requestFocus();
      } else {
        mostrarAlerta('Supera el valor requerido', context);
      }
    }

    if (tempVoucher.valor == '' || [null, 0].contains(int.tryParse(tempVoucher.valor!))) {
      mostrarAlerta('Debe especificar un valor', context);
    } else {
      if (esCash) {
        procesoCash();
      } else {
        procesoNormal();
      }
    }

  }
}