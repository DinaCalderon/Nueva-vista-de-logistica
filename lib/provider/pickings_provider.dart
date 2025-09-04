import 'dart:async';
import 'package:contados_logistica/functions/conectar_api.dart';
import 'package:contados_logistica/models/detas_edit.dart';
import 'package:contados_logistica/models/detas_reens_edit.dart';
import 'package:contados_logistica/models/factus_edit.dart';
import 'package:contados_logistica/models/picks_placa_model.dart';
import 'package:contados_logistica/models/pide_vouch.dart';
import 'package:contados_logistica/models/reens_edit.dart';
import 'package:contados_logistica/pages/transportadoresPages/widgets/agregar_comentario.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/utils/int_format.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:contados_logistica/models/api_images_model.dart';
import 'package:contados_logistica/models/bancos_model.dart';
import 'package:contados_logistica/models/combos_model.dart';
import 'package:contados_logistica/models/detalles_model.dart';
import 'package:contados_logistica/models/enviados_model.dart';
import 'package:contados_logistica/models/facturas_model.dart';
import 'package:contados_logistica/models/lista_model.dart';

import 'package:hive/hive.dart';
import 'package:contados_logistica/models/pickings_entregados_model.dart';
import 'package:contados_logistica/models/transportador_model.dart';
import 'package:contados_logistica/models/user_model.dart';
import 'package:contados_logistica/models/voucher_model.dart';

final boxUser      = Hive.box<String>('user');
final boxPick      = Hive.box<List<String>>('pickings');
final boxPickReenv = Hive.box<List<String>>('picksReenv');
final boxDetalles  = Hive.box<List<String>>('detalles');
final boxVouchers  = Hive.box<List<String>>('vouchers');
final boxVouchPend = Hive.box<List<String>>('vouchPend');

//TODO: QUE LA VERSIÓN SEA IGUAL QUE EN EL FTP => tener en cuenta:
//versionCode y versionName de build.gradle y 
//CFBundleShortVersionString CFBundleVersion de info.plist

const appVersion         = '1.0.74';
const iOSappVersion      = '1.0.24';
var serverVersion        = '';
var iOSserverVersion     = '';
var calidadImgs          = 50;
var reteFuente           = 2.5;
var dirFormulario        = '';

var elSizeWDetas         = 35.0;
var elSizeHDetas         = 35.0;
var elSizeW              = 35.0;
var elSizeH              = 35.0;
var agregandoVouch       = false;
var cancelaRazon         = false;
var conTodas             = false;
var resizeBuscar         = false;
var resizeBuscarDetas    = false;
var estaFactura          = '';
var esteEntry            = '';
var muestraDetallado     = false;
var revisado             = false;
var actualizando         = false;
var detallesFull         = false;
var verImage             = false;
var queCausa             = false;
var cargando             = false;
var reenviando           = false;
var muestraRelog         = false;
var claveRelog           = true;
var queImagen            = '';
var pickingsOnDB         = <Datos>[];
var pickingsOnDBTmp      = <Datos>[];
var combosOnDB           = <Combos>[];
var facturasOnDB         = <DatoFactura>[];
var facturasOnDBTmp      = <DatoFactura>[];
var detallesOnDB         = <DataDetalle>[];
var detallesOnDBTmp      = <DataDetalle>[];
var estasFaturas         = <LogisticaFacturas>[];
var combosFact           = <String>[];
var estosDetalles        = <DataDetalle>[];
var porConductor         = <PorTransportador>[];
var porConductorTmp      = <PorTransportador>[];
var elConductor          = PorTransportador();
var listaFaltantes       = <List<String>>[];
var facturasEntregadas   = <String>[];
var otrasFactus          = <String>[];
var queFoto              = '';
var mostrarMenu          = 0;
var buscandoFaltantes    = false;
var saliendo             = false;
var enRuta               = false;
var enviando             = false;
var seguro               = '';
var conteo               = 0;
var quiereBorrar         = '';
var opcionEnviar         = '';

var losCombos            = <Combos>[];
var lasListas            = <Data>[];
var lasListasReenv       = <Data>[];
var muestraReenv         = <String>[];
var listaFactActual      = <Detalle>[];
var productSelect        = Detalle();
var listaPickActual      = <Data>[];
var listaVouchers        = <Comprobante>[];
var editandoVouch        = Comprobante();

//===============================================================
//=======================  COMPROBANTES =========================
//===============================================================

var urlCash              = '';
var topeCash             = 0;
var estosComprobantes    = <Comprobante>[];
var tempVoucher          = Comprobante();
var pendientes           = false;

//===============================================================
//TODO=================== VARIABLES VOUCHERS ====================
//===============================================================

var listaVouPendientes   = <Comprobante>[];
var valorPendiente       = 0.0;
var pickingsPendientes   = '';
var sistemaPendientes    = '';
var docuNota             = '';
var valorDocu            = 0;
var listaDocusValor      = <ValorFacturas>[];
var vouchersPendientes   = Comprobante();
var infoComprobantes     = <Comprobantes>[];
var dropBancos           = <DropdownMenuEntry<String>>[];
var dropDocus            = <DropdownMenuEntry<String>>[];
var dropDocusTemp        = <DropdownMenuEntry<String>>[];

var totalPicks           = <List<String>>[];
var totalFacturas        = <List<String>>[];
var listaFacturas        = <Data>[];
var productosActual      = <Detalle>[];
var superTotal           = 0;
var totalPendiente       = 0;
var pickActu             = '';
var factActu             = '';
var haceCancela          = false;

var editandoCantidad     = '';
var editandoCantidadController = TextEditingController();

//-----------------------------------------------------------
//-----------------------------------------------------------
//-----------------------------------------------------------

var picksPlaca       = <LosData>[];
var pickEditar       = LosData();
var factusEditar     = <Factus>[];
var factusEditarCopy = <Factus>[];
var detasEditar      = <LosItems>[];
var detasEditarCopy  = <LosItems>[];
var reensEditar      = <Reens>[];
var detasReensEditar = <DetasReens>[];
var vouchEditar      = <Comps>[];
var estaFactu        = '';
var queNoms          = <String>[];
var piensaEditar     = false;
var piensaFiltrar    = false;
var preguntaReen     = false;
var regresaReen      = false;
var preguntaSale     = false;
var estoyEnviando    = false;
var queEnvio          = '';
var cualReen         = '';
var quieroRazones    = '';
var asignaEditDeta   = '';
final filtraControl  = TextEditingController();
final asignaControl  = TextEditingController();
var asignaNode       = FocusNode();
var filtraNode       = FocusNode();

//-----------------------------------------------------------
//-----------------------------------------------------------
//-----------------------------------------------------------

var textTmp              = '';

var datoTmp              = '';
var razonFaltante        = '';
var botonMostrar         = false;

XFile ? laImage;
var estoyReenv            = false;
var preguntaCredito      = false;
var enProceso            = false;
var diasAtras            = 0;
var infoUsuario          = ApiUser();
var elBanco              = '';
var urlBase              = '';

var urlApi               = '';
var upgradeAndroid       = '';
var upgradeIos           = '';
var apiVersion           = '';
var hayReen              = false;
var reenvSoloBase        = true;
var listaBancos          = <ListaBancos>[];
var listaCodsEfectivo    = <CodsEfectivo>[];
var cloudInfo            = <CloudInfo>[];
var listaComenta         = <Comenta>[];
var listaComentaTmp      = <List<dynamic>>[];
var yaEnviado            = YaEnviado(picks: [], detas: [], state: []);
var muestraOpciones      = true;
var estadoSesion         = false;
var estadoPicks          = false;

class PickingsProvider with ChangeNotifier {

  ///CAMBIA LA VARIABLE ENRUTA
  void iniciarRuta (bool data) {
    enRuta = data;
    boxUser.put('enRuta', '$data');
    notifyListeners();
  }

  void modificoEstado (String quien, bool que) {
    switch (quien) {
      case 'Sesión':
        estadoSesion = que;
        break;
      case 'Picks':
        estadoPicks = que;
        break;
      case 'todo':
        estadoPicks     = false;
        estadoSesion    = false;
        break;
      default: null;
    }
    if (!que) {
      muestraOpciones = true;
    } else {
      muestraOpciones = false;
    }
    notifyListeners();
  }

  void eliminarPick(String data) async {
    var newListas = <Data>[];

    for (final i in lasListas) {
      if (i.uHBTCodAlistamient != data) {
        newListas.add(i);
      }
    }

    lasListasReenv.removeWhere((e) => e.uHBTCodAlistamient == data);
    lasListas = newListas;

    quiereBorrar = '';

    if (lasListas.isEmpty) {
      await boxUser.delete('combos');
      await boxUser.delete('pickings');
      await boxVouchers.delete('vouchers');
      // losVoucher = [];
      yaEnviado = YaEnviado(picks: [], detas: [], state: []);
      boxPick.clear();
      iniciarRuta(false);
    } else {
      registrarEnHive();
    }
    notifyListeners();
    granTotal();
  }

  String fechaOrdenada(String data) {
    var rta = '';
    final meses = ['ENE','FEB','MAR','ABR','MAY','JUN','JUL','AGO','SEP','OCT','NOV','DIC'];
    final laFecha = data.split('-');
    rta = '${laFecha[2]} ${meses[int.parse(laFecha[1])-1]} ${laFecha[0]}';
    return rta;
  }

  String totalIniProductSerk(String itemCode) {
    var valor = 0.0;
    for (final factu in lasListas) {
      if (factu.docEntry == factActu.split('|')[0]) {
        final descu = 1 - (double.parse(factu.discPrcnt!) / 100);
        final pronto = factu.prontoPago! ? 0.98 : 1.0;
        for (final item in factu.detalle!) {
          if (item.itemCode == itemCode) {
            final cant = int.parse(item.limit!);
            final price = double.parse(item.price!);
            final iva = double.parse(item.vatSum!);
            valor += (price * pronto * cant * descu) + iva;
            break;
          }
        }
      }
    }
    return'\$${valor.round()}'.formatDecimal();
  }

  String totalActualProduct(String itemCode) {
    var valor = 0.0;
    for (final factu in lasListas) {
      if (factu.docEntry == estaFactura().docEntry) {
        for (final item in factu.detalle!) {
          if (item.itemCode == itemCode) {
            final cant = int.parse(item.quantity!);
            final price = double.parse(item.price!);
            valor += price * cant;
            break;
          }
        }
      }
    }
    return'\$${valor.round()}'.formatDecimal();
  }

  String totalIniProduct(String itemCode) {
    var valor = 0.0;
    for (final factu in lasListas) {
      if (factu.docEntry == estaFactura().docEntry) {
        final descuSerk = 1 - (double.parse(factu.discPrcnt!) / 100);
        for (final item in factu.detalle!) {
          if (item.itemCode == itemCode) {
            final cant = int.parse(item.limit!);
            final price = double.parse(item.price!);
            final descu = 1 - (item.descu!);
            final elPrice = cant * price * descu;
            final priceSerk  = elPrice * descuSerk;
            final elIva = descuSerk < 1 ? double.parse(item.vatPrcnt!) / 100 : item.tax!;
            final iva = priceSerk * elIva;
            valor += priceSerk + iva;
            break;
          }
        }
      }
    }
    return'\$${valor.round()}'.formatDecimal();
  }

  String totalProduct(String itemCode) {
    var valor = 0.0;
    for (final factu in lasListas) {
      if (factu.docEntry == estaFactura().docEntry) {
        final descuSerk = 1 - (double.parse(factu.discPrcnt!) / 100);
        for (final item in factu.detalle!) {
          if (item.itemCode == itemCode) {
            final cant = int.parse(item.quantity!);
            final price = double.parse(item.price!);
            final descu = 1 - (item.descu!);
            final elPrice = cant * price * descu;
            final priceSerk = elPrice * descuSerk;
            final iva = descuSerk < 1 ? (1 + (double.parse(item.vatPrcnt!)/100)) : (1 + item.tax!);
            valor += priceSerk * iva;
            break;
          }
        }
        break;
      }
    }
    return'\$${valor.round()}'.formatDecimal();
  }

  String totalProduct2(String itemCode) {
    var valor = 0.0;
    for (final factu in lasListas) {
      if (factu.docEntry == estaFactura().docEntry) {
        for (final item in factu.detalle!) {
          if (item.itemCode == itemCode) {
            final cant = int.parse(item.quantity!);
            final price = double.parse(item.price!);
            final descu = 1 - (item.descu!);
            final elPrice = cant * price * descu;
            final iva = 1 + (double.parse(item.vatPrcnt!)/100);
            valor += elPrice * iva;
            break;
          }
        }
        break;
      }
    }
    return'\$${valor.round()}'.formatDecimal();
  }

  void cambiaMuestraDetallado(bool data) {
    muestraDetallado = data;
    notifyListeners();
  }

  bool tieneSerk() {
    var tiene = false;
    for (final factu in lasListas) {
      if (factu.docEntry == factActu.split('|')[0]) {
        tiene = double.parse(factu.discPrcnt!) > 0;
        break;
      }
    }
    return tiene;
  }

  String totalProductSerk(String itemCode) {
    var valor = 0.0;

    for (final factu in lasListas) {
      if (factu.docEntry == factActu.split('|')[0]) {
        final pronto = factu.prontoPago! ? 0.98 : 1.0;
        final descu = 1 - (double.parse(factu.discPrcnt!) / 100);
        for (final item in factu.detalle!) {
          if (item.itemCode == itemCode) {
            final cant = int.parse(item.quantity!);
            final price = double.parse(item.price!);
            final preIva = double.parse(item.vatSum!) / double.parse(item.limit!);
            final iva = preIva * cant;
            valor += (price * pronto * cant * descu) + iva;
            break;
          }
        }
      }
    }
    return'\$${valor.round()}'.formatDecimal();
  }

  ///AIGNA CÓDIGO DE PICK A LA VARIABLE pickActu
  void pickActual(String pick) {
    pickActu = pick;
    notifyListeners();
  }

  ///AGREGA PICKS PARA REVISARLOS EN LA VISTA DETALLE PAGE
  void crearListaPicks(String data) {
    listaPickActual = lasListas.where((e) => e.uHBTCodAlistamient == data).toList();
    listaPickActual.sort((a, b) => a.docNum!.compareTo(b.docNum!));
    notifyListeners();
  }

  ///CREA LISTA FILTRADA
  void filtrarPicks(String data) {
    listaPickActual = [];
    final esta = lasListas.where((e) => e.uHBTCodAlistamient == pickActu);
    if (data != '') {
      for (final i in esta) {
        var detas = '';
        for (final deta in i.detalle!) {
          detas = '$detas${deta.itemCode},';
        }
        final check = '${i.docEntry!.toLowerCase()} ${i.docNum!.toLowerCase()} ${i.cardCode!.toLowerCase()} ${i.cardName!.toLowerCase()} ${detas.toLowerCase()}';
        if (check.contains(data.toLowerCase())) {
          listaPickActual.add(i);
        }
      }
    } else {
      for (final i in esta) {
        listaPickActual.add(i);
      }
    }
    listaPickActual.sort((a, b) => a.docNum!.compareTo(b.docNum!));
    notifyListeners();
  }

  ///CREA LISTA FILTRADA
  void modifyFiltroDetalles(String data) {

    productosActual = [];

    for (final esta in lasListas.where((e) => e.docEntry == factActu.split('|')[0])){
      if (data != '') {
        for (final i in esta.detalle!) {
          final check = '${i.itemCode!.toLowerCase()} ${i.dscription!.toLowerCase()}';
          if (check.contains(data.toLowerCase())) {
            productosActual.add(i);
          }
        }
      } else {
        for (final i in esta.detalle!) {
          productosActual.add(i);
        }
      }
    }
    productosActual.sort((a, b) => a.itemCode!.compareTo(b.itemCode!));

    notifyListeners();
  }

  void filtrarPicksOnDB(String data) {
    pickingsOnDBTmp = [];
    if (data != '' && pickingsOnDB.isNotEmpty) {
      for (final i in pickingsOnDB) {
        if (i.uHBTCodAlistamient!.contains(data)) {
          pickingsOnDBTmp.add(i);
        }
      }
    } else {
      pickingsOnDBTmp = pickingsOnDB;
    }
    notifyListeners();
  }

  void apagaBoton() {
    botonMostrar = false;
    notifyListeners();
  }

  ///ASIGNA UN ITEMCODE A LA VARIABLE editandoCantidad
  void setEditandoCantidad(String data) {
    editandoCantidad = data;
    editandoCantidadController = TextEditingController();
    notifyListeners();
  }

  ///AUMENTA O DISMINUYE LA CANTIDAD DEL DETALLE
  void setCantidad (Detalle deta, String data) {
    final nuevaCant = int.tryParse(data) ?? 0;
    final limite = int.parse(deta.limit!);
    var cant = 0;
    if (nuevaCant < 0) {
      cant = 0;
    } else if (nuevaCant > limite) {
      cant = limite;
    } else {
      cant = nuevaCant;
    }
    deta.quantity = '$cant';
    actualizaCant(deta, cant);
    notifyListeners();
  }

  ///AUMENTA O DISMINUYE LA CANTIDAD DEL DETALLE
  void alteraCantidad (Detalle deta, int agrega) {
    var cant = 0;
    final oldCant = int.parse(deta.quantity!);
    final limit = int.parse(deta.limit!);
    if (oldCant + agrega > limit) {
      cant = limit;
    } else if (oldCant + agrega < 0) {
      cant = 0;
    } else {
      cant = oldCant + agrega;
    }
    deta.quantity = '$cant';
    notifyListeners();
    actualizaCant(deta, cant);
  }

  bool hayDevs(String pick) {
    var hay = false;

    final estas = lasListas.where((e) => e.uHBTCodAlistamient == pick).toList();

    hay = estas.any((e) => e.detalle!.any((i) => i.quantity != i.limit));

    return hay;
  }

  ///MUESTRA EL TOTAL DEVUELTO
  int totalDevSin(String data) {
    final este = lasListas.where((e) => e.uHBTCodAlistamient == data).toList();
    var valor = 0.0;
    for (final i in este) {
      if (i.checked!) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final deta in i.detalle!) {
          final cant   = int.parse(deta.limit!) - int.parse(deta.quantity!);
          final price  = double.parse(deta.price!);
          final descu  = 1 - (deta.descu!);
          final elPrice = cant * price * descu;
          final priceSerk = elPrice * descuSerk;
          final iva = descuSerk < 1 ? (1 + (double.parse(deta.vatPrcnt!)/100)) : (1 + deta.tax!);
          valor +=  priceSerk * iva;
        }
      }
    }

    return valor.round();
  }


  ///MUESTRA EL TOTAL DEVUELTO
  int totalDevsTotal(String data) {
    final este = lasListas.where((e) => e.uHBTCodAlistamient == data).toList();
    var valor = 0.0;
    for (final i in este) {
      if (i.checked!) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final deta in i.detalle!) {
          final cant       = int.parse(deta.limit!) - int.parse(deta.quantity!);
          final price      = double.parse(deta.price!);
          final descu      = 1 - (deta.descu!);
          final elPrice    = cant * price * descu;
          final priceSerk  = elPrice * descuSerk;
          final iva        = 1 + (descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!);
          valor += priceSerk * iva;
        }
      }
    }

    return valor.round();
  }

  ///MUESTRA EL TOTAL DEVUELTO
  int totalCreditoConIva(String data) {
    var subT = 0.0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data && i.checked! && i.credito!) {
        for (final det in i.detalle!) {
          final cant = int.parse(det.quantity!);
          final price = double.parse(det.priceAfVat!);
          subT += cant * price;
        }
      }
    }
    return subT.round();
  }

  ///MUESTRA EL TOTAL DEVUELTO
  int totalCreditoFinal(String data) {
    var subT = 0.0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data && i.checked! && i.credito!) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final det in i.detalle!) {
          final cant = int.parse(det.quantity!);
          final price = double.parse(det.price!);
          final descu = 1 - (det.descu!);
          final elPrice = cant * price * descu;
          final esteSerk = elPrice * descuSerk;
          final iva = descuSerk < 1 ? (1 + (double.parse(det.vatPrcnt!)/100)) : (1 + det.tax!);
          subT += esteSerk * iva;
        }
      }
    }
    return subT.round();
  }

  ///MUESTRA EL TOTAL DEVUELTO
  int totalDevSinIva(String data) {
    var subT = 0.0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data && i.checked!) {
        for (final deta in i.detalle!) {
          if (deta.quantity != deta.limit) {
            final precio = double.parse(deta.price!);
            final cant   = int.parse(deta.limit!) - int.parse(deta.quantity!);
            subT += precio * cant;
          }
        }
      }
    }
    return subT.round();
  }

  ///MUESTRA EL TOTAL DEVUELTO
  int totalCredis(String data) {
    var subT = 0.0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data && i.checked! && i.credito!) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final deta in i.detalle!) {
          final price = double.parse(deta.price!);
          final cant  = int.parse(deta.quantity!);
          final descu = 1 - (deta.descu!);
          final elPrice = cant * price * descu;
          final esteSerk = elPrice * descuSerk;
          final iva = descuSerk < 1 ? (1 + (double.parse(deta.vatPrcnt!)/100)) : (1 + deta.tax!);
          subT += esteSerk * iva;
        }
      }
    }
    return subT.round();
  }

  ///ACTUALIZA LA NUEVA CANTIDAD
  void actualizaCant(Detalle deta, int cant) {
    final unidad    = int.parse(deta.gTotal!)/int.parse(deta.limit!);
    final cantLimit = int.parse(deta.limit!);
    final cant      = int.parse(deta.quantity!);
    final nuTotal   = int.parse(deta.gTotal!) - (unidad * (cantLimit - cant));
    deta.quantity   = '$cant';
    deta.subTotal   = '$cant' == deta.limit ? deta.gTotal : cant == 0 ? '0' : '${nuTotal.round()}';
    deta.comentarioRuta = cant == cantLimit ? null : '';
    registrarEnHive();
    notifyListeners();
  }

  /// ENTREGA EL TOTAL INICIAL DEL PICK
  int totalPick(String data) {
    var total = 0.0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final deta in i.detalle!) {
          final cant  = int.parse(deta.limit!);
          final price = double.parse(deta.price!);
          final descu = 1 - (deta.descu!);
          final elPrice = cant * price * descu;
          final esteSerk = elPrice * descuSerk;
          final iva = 1 + (descuSerk < 1 ? (double.parse(deta.vatPrcnt!) / 100) : deta.tax!);
          total += esteSerk * iva;
        }
      }
    }
    return total.round();
  }

  /// ENTREGA EL TOTAL INICIAL DEL PICK
  int totalPickSinIva(String data) {
    var total = 0.0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data) {
        for (final deta in i.detalle!) {
          final cant = int.parse(deta.limit!);
          final precio = double.parse(deta.price!);
          total += precio * cant;
        }
      }
    }
    return total.round();
  }

  /// ENTREGA EL TOTAL INICIAL DEL PICK
  int totalPickConDes(String data) {
    var total = 0.0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final deta in i.detalle!) {
          final cant = int.parse(deta.limit!);
          final price = double.parse(deta.price!);
          final descu = 1 - (deta.descu!);
          total += (cant * price * descu) * descuSerk;
        }
      }
    }
    return total.round();
  }

  /// ENTREGA EL TOTAL INICIAL DEL PICK
  int totalIvaIni(String data) {
    var total = 0.0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100); 
        for (final deta in i.detalle!) {
          final cant = int.parse(deta.limit!);
          final price = double.parse(deta.price!);
          final descu = 1 - (deta.descu!);
          final iva = descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!;
          total += ((cant * price * descu) * descuSerk) * iva;
        }
      }
    }
    return total.round();
  }

  void guardaTotal(String pick, String total) {
    if (!totalPicks.any((e) => e[0] == pick)) {
      totalPicks.add([pick, total]);
    }
    notifyListeners();
  }


  /// ENTREGA EL TOTAL DEL PICK
  int totalActuIvaPick(String pick) {
    var valor = 0.0;
    for (var i in lasListas) {
      if (i.uHBTCodAlistamient == pick && i.checked! && !i.credito!) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final deta in i.detalle!) {
          final cant = int.parse(deta.quantity!);
          final price = double.parse(deta.price!);
          final descu = 1 - (deta.descu!);
          final iva = descuSerk < 1 ? (double.parse(deta.vatPrcnt!) / 100) : deta.tax!;
          valor += ((cant * price * descu) * descuSerk) * iva;
        }
      }
    }
    return valor.round();
  }

  /// ENTREGA EL TOTAL DEL PICK
  int totalActualPick(String pick) {
    var valor = 0.0;

    final este = lasListas.where((e) => e.uHBTCodAlistamient == pick && !e.credito!).toList();

    for (final i in este) {
      if (i.checked!) {
        final pronto = i.prontoPago! ? 0.02 : 0;
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        if (!i.credito!) {
          for (final deta in i.detalle!) {
            final cant    = int.parse(deta.quantity!);
            final price   = double.parse(deta.price!);
            final descu   = 1 - (deta.descu!);
            final elPrice = cant * price * descu;
            final esteSerk = elPrice * descuSerk;
            final iva     = esteSerk * (descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!);
            final estePronto = esteSerk * pronto;
            valor += esteSerk - estePronto + iva;
          }
        }
      }
    }
    return valor.round();
  }

  /// ENTREGA EL TOTAL DEL PICK
  int totalActualSin(String pick) {
    var valor = 0.0;
    for (var i in lasListas) {
      if (i.uHBTCodAlistamient == pick && i.checked! && !i.credito!) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final deta in i.detalle!) {
          final cant = int.parse(deta.quantity!);
          final price = double.parse(deta.price!);
          final descu = 1 - (deta.descu!);
          valor += (cant * price * descu) * descuSerk;
        }
      }
    }
    return valor.round();
  }

  /// ENTREGA EL TOTAL DESCUENTOS DEL PICK
  int totalDescus(String pick) {
    var valor = 0.0;
    for (var i in lasListas) {
      if (i.uHBTCodAlistamient == pick && i.checked! && !i.credito!) {
        final descuSerk = double.parse(i.discPrcnt!) / 100;
        final pronto = i.prontoPago! ? 0.02 : 0;
        for (final deta in i.detalle!) {
          final price = double.parse(deta.price!);
          final cant  = int.parse(deta.quantity!);
          final descu = 1 - deta.descu!;
          final elPrice = cant * price * descu;
          final priceSerk = elPrice * (1 - descuSerk);
          valor += priceSerk * pronto;
        }
      }
    }
    return valor.round();
  }

  /// ENTREGA EL TOTAL DESCUENTOS DEL PICK
  int totalDescuActu(String pick) {
    var valor = 0.0;
    for (var i in lasListas) {
      if (i.uHBTCodAlistamient == pick && i.checked! && !i.credito!) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        final pronto = i.prontoPago! ? 0.02 : 0;
        for (final deta in i.detalle!) {
          final price = double.parse(deta.price!);
          final cant  = int.parse(deta.quantity!);
          final descu = 1 - (deta.descu!);
          final elPrice = cant * price * descu;
          final esteSerk = elPrice * descuSerk;
          valor += esteSerk * pronto;
        }
      }
    }
    return valor.round();
  }

  int totalPrice(String id) {
    var valor = 0.0;
    for (final i in lasListas.where((e) => e.uHBTCodAlistamient == id)) {
      final ya = i.checked!;
      final b = i.esBase!;
      final c = i.credito!;
      final de = i.docEntry!;

      final totalPrice = !ya || c ? 0 : totalFacturaActualConIva(de);
      final decuento = !ya || c || !b ? 0 : totalProntoFacturaActual(de);
      valor += (totalPrice - decuento);
    }
    return valor.round();
  }

  String totalPriceFact() {
    var valor = 0.0;
    for (final i in lasListas) {
      final ya = i.checked!;
      final b = i.esBase!;
      final c = i.credito!;
      final de = i.docEntry!;
      final totalPrice = !ya || c ? 0 : PickingsProvider().totalFacturaActualConIva(de);
      final decuento = !ya || c || !b ? 0 : totalProntoFacturaActual(de);
      valor += (totalPrice - decuento);
    }
    return '${valor.round()}';
  }

  /// ENTREGA EL TOTAL DESCUENTOS DEL PICK
  int totalCargue(String pick) {
    var valor = 0.0;
    for (var i in lasListas) {
      final pronto = i.prontoPago! ? 0.02 : 0;
      final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
      if (i.uHBTCodAlistamient == pick && i.checked! && !i.credito!) {
        for (final deta in i.detalle!) {
          final price      = double.parse(deta.price!);
          final cant       = int.parse(deta.quantity!);
          final descu      = 1 - (deta.descu!);
          final elPrice    = cant * price * descu;
          final esteSerk   = elPrice * descuSerk;
          final elIva      = descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!;
          final iva        = esteSerk * elIva;
          final estePronto = esteSerk * pronto;
          valor += esteSerk - estePronto + iva;
        }
      }
    }
    return valor.round();
  }

  void granTotal() {
    superTotal = 0;
    for (final i in dividirPicks()) {
      superTotal += totalActualPick(i[0]);
    }
    notifyListeners();
  }

  ///TOTALIZA UNA FACTURA
  int totalFactuConDescu(String entry) {
    var valor = 0.0;

    if (lasListas.isNotEmpty) {

      for (final data in lasListas) {
        if (data.docEntry == entry) {
          final descuSerk = 1 - (double.parse(data.discPrcnt!) / 100);
          for (final deta in data.detalle!) {
            final cant  = int.parse(deta.limit!);
            final price = double.parse(deta.price!);
            final descu = 1 - (deta.descu!);
            valor += (cant * price * descu) * descuSerk;
          }
        }
      }
    }

    return valor.round();
  }

  ///TOTALIZA UNA FACTURA
  int totalIvaFacturaIni(String entry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final data in lasListas) {
        if (data.docEntry == entry) {
          final descuSerk = 1 - (double.parse(data.discPrcnt!) / 100);
          for (final deta in data.detalle!) {
            final cant  = int.parse(deta.limit!);
            final price = double.parse(deta.price!);
            final descu = 1 - (deta.descu!);
            final iva = descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!;
            valor += ((cant * price * descu) * descuSerk) * iva;
          }
          break;
        }
      }
    }
    return valor.round();
  }

  ///TOTALIZA UNA FACTURA
  int totalIniFactura(String entry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final data in lasListas) {
        if (data.docEntry == entry) {
          final descuSerk = 1 - (double.parse(data.discPrcnt!) / 100);
          for (final deta in data.detalle!) {
            final cant       = int.parse(deta.limit!);
            final price      = double.parse(deta.price!);
            final descu      = 1 - (deta.descu!);
            final elPrice    = cant * price * descu;
            final priceSerk  = elPrice * descuSerk;
            final iva = 1 + (descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!);
            valor += priceSerk * iva;
          }
        }
      }
    }
    return valor.round();
  }

  ///TOTALIZA UN DETALLE
  void detalleEnCero(String itemCode) {
    for (final i in lasListas) {
      if (i.docEntry == factActu.split('|')[0]){
        for (final deta in i.detalle!) {
          if (deta.itemCode == itemCode) {
            deta.quantity = deta.quantity == '0' ? deta.limit : '0';
            actualizaCant(deta, int.parse(deta.quantity!));
          }
        }
      }
    }
    notifyListeners();
  }

  ///TOTALIZA DETALLE PENDIENTE
  int totalCredito(String entry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final este in lasListas) {
        if (este.docEntry == entry && este.credito!) {
          final descuSerk = 1 - (double.parse(este.discPrcnt!) / 100);
          for (var deta in este.detalle!) {
            final cant = int.parse(deta.quantity!);
            final price = double.parse(deta.price!);
            final descu = 1 - (deta.descu!);
            final elPrice = cant * price * descu;
            final priceSerk  = elPrice * descuSerk;
            final iva = 1 + (descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!);
            valor += priceSerk * iva;
          }
          break;
        }
      }
    }
    return valor.round();
  }

  void verDevs(bool data, String docEntry) {
    for (final i in lasListas) {
      if (i.docEntry == docEntry) {
        i.queDevs = data;
        break;
      }
    }
    notifyListeners();
  }

  List<Widget> estosDevs(String docEntry) {
    var rta = <Widget>[];
    for (final estos in lasListas) {
      if (estos.docEntry == docEntry) {
        final estosDetas = estos.detalle!.where((e) => e.quantity != e.limit).toList();
        for (final i in estosDetas) {
          final limit = int.parse(i.limit!);
          final cant = limit - int.parse(i.quantity!);
          rta.add(Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(i.itemCode!),
              Text(' - $cant / $limit - '),
              Text(i.comentarioRuta!.split('|').last),
            ],
          ));
        }
        break;
      }
    }
    return rta;
  }

  ///TOTALIZA DETALLE PENDIENTE
  int totalDetasPendconDescu(String entry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final este in lasListas) {
        if (este.docEntry == entry) {
          final descuSerk = 1 - (double.parse(este.discPrcnt!) / 100);
          for (var deta in este.detalle!) {
            final cant    = int.parse(deta.limit!) - int.parse(deta.quantity!);
            final price   = double.parse(deta.price!);
            final descu   = 1 - (deta.descu!);
            final elPrice = price * cant * descu;
            final priceSerk  = elPrice * descuSerk;
            final iva = 1 + (descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!);
            valor += priceSerk * iva;
          }
          break;
        }
      }
    }
    return valor.round();
  }

  ///ENTREGA TOTAL DE UNA FACTURA
  int totalPagadoFactura(String entry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final este in lasListas) {
        if (este.docEntry == entry) {
          final descuSerk = 1 - (double.parse(este.discPrcnt!) / 100);
          for (var deta in este.detalle!) {
            final cant  = int.parse(deta.quantity!);
            final price = double.parse(deta.price!);
            final descu = 1 - (deta.descu!);
            valor += (cant * price * descu) * descuSerk;
          }
          break;
        }
      }
    }
    return valor.round();
  }
  
  ///ENTREGA TOTAL DE UNA FACTURA
  int totalFacturaActual(String docEntry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final i in lasListas) {
        if (i.docEntry == docEntry) {
          final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
          // final pronto = i.prontoPago! ? 0.02 : 0;
          for (var deta in i.detalle!) {
            final cant       = int.parse(deta.quantity!);
            final price      = double.parse(deta.price!);
            final descu      = 1 - (deta.descu!);
            final elPrice    = cant * price * descu;
            final priceSerk  = elPrice * descuSerk;
            final eliva      = descuSerk < 1 ? (double.parse(deta.vatPrcnt!) / 100) : deta.tax!;
            // final elPronto   = pronto * priceSerk;
            final iva        = eliva * priceSerk;
            // valor += priceSerk - elPronto + iva;
            valor += priceSerk + iva;
          }
          break;
        }
      }
    }
    return (valor).round();
  }

  ///ENTREGA TOTAL DE UNA FACTURA
  int totalFacturaActuConPronto(String docEntry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final i in lasListas) {
        if (i.docEntry == docEntry) {
          final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
          final pronto = cumpleParaPronto(i.docNum!) ? 0.02 : 0;
          for (var deta in i.detalle!) {
            final cant       = int.parse(deta.quantity!);
            final price      = double.parse(deta.price!);
            final descu      = 1 - (deta.descu!);
            final elPrice    = cant * price * descu;
            final priceSerk  = elPrice * descuSerk;
            final elPronto   = priceSerk * pronto;
            final eliva      = descuSerk < 1 ? (double.parse(deta.vatPrcnt!) / 100) : deta.tax!;
            final iva        = eliva * priceSerk;
            valor += priceSerk - elPronto + iva;
          }
          break;
        }
      }
    }
    return (valor).round();
  }

  bool cumpleParaPronto(String docNum) {
    var totalPropio = 0.0;
    var totalOtras = 0.0;
    var cumple = false;

    late Data miFactu;

    for (final i in lasListas) {
      if (i.docNum == docNum) {
        miFactu = i;
        break;
      }
    }
      
    

    final otras = lasListas.where((e) => e.docNum == miFactu.docNum && e.docEntry != miFactu.docEntry).toList();

    for (final i in lasListas) {
      if (i.docEntry == factActu.split('|')[0]) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (var deta in i.detalle!) {
          final cant  = int.parse(deta.quantity!);
          final price = double.parse(deta.price!);
          final descu = 1 - (deta.descu!);
          totalPropio += (cant * price * descu) * descuSerk;
        }
        if ((totalPropio >= 300000 || i.groupNum != '11') && i.esBase!) {
          cumple = true;
        } else {
          if (otras.isNotEmpty && i.groupNum == '11' && i.esBase!) {
            for (final j in otras) {
              if (j.checked!) {
                for (var deta in j.detalle!) {
                  final cant  = int.parse(deta.quantity!);
                  final price = double.parse(deta.price!);
                  final descu = 1 - (deta.descu!);
                  totalOtras += (cant * price * descu) * descuSerk;
                }
              }
              if (totalPropio + totalOtras >= 300000) {
                cumple = true;
              }
            }            
          }
        }
        break;
      }
    }
    return cumple;
  }

  ///ENTREGA TOTAL DE UNA FACTURA
  int totalFacturaActualConIva(String docEntry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final i in lasListas) {
        if (i.docEntry == docEntry) {
          final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
          for (var deta in i.detalle!) {
            final cant       = int.parse(deta.quantity!);
            final price      = double.parse(deta.price!);
            final descu      = 1 - (deta.descu!);
            final elPrice    = cant * price * descu;
            final priceSerk  = elPrice * descuSerk;
            final iva = 1 + (descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!);
            valor += priceSerk * iva;
          }
          break;
        }
      }
    }
    return (valor).round();
  }

  double totalProntoFacturaActual(String docEntry) {
    var miValor = 0.0;
    var pronto = 0.0;
    
    late Data estaFactura;

    for (final data in lasListas) {
      if (data.docEntry == docEntry) {
        estaFactura = data;
        if (data.esBase!) {
          final descuSerk = 1 - (double.parse(data.discPrcnt!) / 100);
          for (final deta in data.detalle!) {
            final cant  = int.parse(deta.quantity!);
            final price = double.parse(deta.price!);
            final descu = 1 - (deta.descu!);
            miValor += (cant * price * descu) * descuSerk;
          }          
        }
        break;
      }
    }

    if (miValor >= 300000 || estaFactura.groupNum != '11') {
      pronto = miValor * 0.02;
    } else {
      var todos = 0.0;
      final lasOtras = lasListas.where((e) {
        var pasa = false;
        if (e.cardCode == estaFactura.cardCode && e.checked! && !e.credito! && e.docEntry != estaFactura.docEntry && e.esBase!) {
          pasa = true;
        }
        return pasa;
      }).toList();
      for (final estaOtra in lasOtras) {
        final descuSerk = 1 - (double.parse(estaOtra.discPrcnt!) / 100);
        for (final deta in estaOtra.detalle!) {
          final cant  = int.parse(deta.quantity!);
          final price = double.parse(deta.price!);
          final descu = 1 - (deta.descu!);
          todos += (cant * price * descu) * descuSerk;
        }
      }
      if (todos + miValor >= 300000) {
        pronto = miValor * 0.02;
      }
    }
    return pronto;
  }

  ///ENTREGA TOTAL DE UNA FACTURA
  int totalFacturaActualSinSerk(String docEntry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final i in lasListas) {
        if (i.docEntry == docEntry) {
          final pronto = i.prontoPago! ? 0.02 : 0;
          for (var deta in i.detalle!) {
            final cant       = int.parse(deta.quantity!);
            final price      = double.parse(deta.price!);
            final descu      = 1 - deta.descu!;
            final elPrice    = cant * price * descu;
            final estePronto = elPrice * pronto;
            final iva        = (double.parse(deta.vatPrcnt!) / 100) * elPrice;
            valor += elPrice - estePronto + iva;
          }
          break;
        }
      }
    }
    return valor.round();
  }

  ///ENTREGA TOTAL DE UNA FACTURA
  int totalIvaFacturaActual(String entry) {
    var valor = 0.0;
    if (lasListas.isNotEmpty) {
      for (final este in lasListas) {
        if (este.docEntry == entry) {
          final descuSerk = 1 - (double.parse(este.discPrcnt!) / 100);
          for (var deta in este.detalle!) {
            final cant = int.parse(deta.quantity!);
            final price = double.parse(deta.price!);
            final descu = 1 - (deta.descu!);
            final elPrice = cant * price * descu;
            final priceSerk  = elPrice * descuSerk;
            final iva = descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!;
            valor += priceSerk * iva;
          }
          break;
        }
      }
    }
    return valor.round();
  }


  int totalDescuFactura(String entry) {
    var valor = 0.0;

    if (lasListas.isNotEmpty) {

      for (final data in lasListas) {
        if (data.docEntry == entry) {
          final descuSerk = 1 - (double.parse(data.discPrcnt!) / 100);
          final pronto = data.prontoPago! ? 0.02 : 0;
          for (final deta in data.detalle!) {
            final cant  = int.parse(deta.quantity!);
            final price = double.parse(deta.price!);
            final descu = 1 - (deta.descu!);
            final elPrice = price * cant * descu;
            final priceSerk  = elPrice * descuSerk;
            valor += priceSerk * pronto;
          }
        }
      }
    }

    return (valor).round();
  }

  ///AQUÍ CUENTO CUÁNTOS PICK HAY, DE UN CÓDIGO ESPECÍFICO
  int picksCounter(String data) {
    var count = 0;
    for (final i in lasListas) {
      i.uHBTCodAlistamient == data ? count++ : null;
    }
    return count;
  }

  ///ACTUALIZA LA VARIABLE CHECKED DE UNA FACTURA
  void cobrarPick() {
    for (final i in lasListas) {
      if (i.docEntry == esteEntry) {
        i.checked = true;
      }
    }
    notifyListeners();
    granTotal();
    registrarEnHive();
  }

  ///RETORNA LA CANTIDAD DE FACTURAS COBRADAS
  int yaCobrado(String data) {

    var cont = 0;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data && i.checked!) {
        cont++;
      }
    }
    return cont;
  }

  ///RETORNA TRUE SI EL PICKING EXISTE EN LA LISTA
  bool existePick(String data) => lasListas.any((e) => e.uHBTCodAlistamient == data);

  void guardaPicksPlaca(List<LosData> data) {
    picksPlaca = data;
    notifyListeners();
  }

  ///TODO: AGREGA PICKS A LA LISTA Y LOS ENVÍA A HIVE
  void guardarPicks(List<Data> data, bool esBase) {
    final code = data.first.uHBTCodAlistamient!;
    if (code != 'Fallo de conexión o el picking no existe') {
      for (final i in data) {
        final estePick = Data(
          uHBTCodAlistamient : i.uHBTCodAlistamient,
          docEntry           : i.docEntry,
          docNum             : i.docNum,
          docDate            : i.docDate,
          cardCode           : i.cardCode,
          cardName           : i.cardName,
          slpCode            : i.slpCode,
          extraMonth         : i.extraMonth,
          extraDays          : i.extraDays,
          groupNum           : esBase ? i.groupNum : '11',
          docType            : i.docType,
          series             : i.series,
          project            : i.project,
          numAtCard          : i.numAtCard,
          docTotal           : i.docTotal,
          discPrcnt          : i.discPrcnt,
          checked            : i.checked ?? false,
          comentario         : i.comentario,
          esBase             : esBase,
          credito            : i.credito ?? false,
          prontoPago         : i.prontoPago ?? false,
          canalComercial     : i.canalComercial,
          sistemaOrigen      : i.sistemaOrigen,
          queDevs            : false,
          detalle            : <Detalle>[],
        );
        for (final det in i.detalle!) {
          final price = double.parse(det.price!);
          final cant = int.parse(det.quantity!);
          final descu = double.parse(det.discPrcnt!) / 100;
          final elPrice = (price * cant * (1 - descu)).round();
          final total = double.parse(det.gTotal!);
          final totalIva = elPrice == 0 ? 0.0 : ((total / elPrice) - 1);
          estePick.detalle!.add(Detalle(
            docEntry       : det.docEntry,
            itemCode       : det.itemCode,
            ean            : det.ean,
            dscription     : det.dscription,
            slpCode        : det.slpCode,
            docNum         : det.docNum,
            whsCode        : det.whsCode,
            ocrCode        : det.ocrCode,
            baseType       : det.baseType,
            baseEntry      : det.baseEntry,
            baseLine       : det.baseLine,
            lineNum        : det.lineNum,
            taxCode        : det.taxCode,
            limit          : det.quantity,
            quantity       : det.quantity,
            price          : det.price,
            vatPrcnt       : det.vatPrcnt,
            discPrcnt      : det.discPrcnt,
            lineTotal      : det.lineTotal,
            gTotal         : det.gTotal,
            priceAfVat     : det.priceAfVat,
            muestra        : det.muestra ?? false,
            subTotal       : det.gTotal,
            vatSum         : det.vatSum,
            comentarioRuta : '',
            descu          : descu,
            tax            : totalIva,
            taxOnly        : det.taxOnly ?? 'N',
          ));
        }
        if (lasListas.isEmpty) {
          boxPick.clear();
          losCombos.clear();
        }
        lasListas.add(estePick);
      }
      registrarEnHive();
      listarEnHive(code);
    }
    notifyListeners();
  }

  void guardarCombos(List<Combos> data, bool esBase) {
    for (final i in data) {
      if (!losCombos.any((e) => e.idCombo == i.idCombo && e.esBase == esBase)) {
        losCombos.add(Combos(
          idCombo : i.idCombo,
          esBase  : esBase,
          items   : i.items
        ));
      }
    }
    notifyListeners();
    guardaCombosHive();
  }

  void guardaCombosHive(){
    var unosCombos = '';

    for (final i in losCombos) {
      var items = '';
      for (final item in i.items!) {
        items = items == '' ? '${item.code}***${item.item}***${item.quantity}' : '$items---${item.code}***${item.item}***${item.quantity}';
      }
      unosCombos = unosCombos == '' ? '${i.idCombo}+++${i.esBase}:::$items' : '$unosCombos|${i.idCombo}+++${i.esBase}:::$items';
    }

    boxUser.put('combos', unosCombos);
    notifyListeners();
  }

  ///SI HAY MÁS DE UN PICK, MUESTRA CADA UNO
  List<List<String>> dividirPicks() {
    var lista = <List<String>>[];
    for (final i in lasListas) {
      lista.any((e) => e[0] == i.uHBTCodAlistamient) ? null : lista.add([i.uHBTCodAlistamient!, i.docEntry!]);
    }
    return lista;
  }

  ///ORDENA LISTA DE QUÉ PICKINGS HAY EN UNA LISTA DE STRINGS Y SE GUARDAN EN HIVE
  void listarEnHive(String code) {
    if (boxUser.get('pickings') == null) {
      boxUser.put('pickings', code);
    } else {
      var data = boxUser.get('pickings');
      data = '$data|||$code';
      boxUser.put('pickings', data);
    }
  }

  ///ORDENA LAS FACTURAS DE UN PICKING EN UNA LISTA DE STRINGS Y SE GUARDAN EN HIVE
  void registrarEnHive() async {
    var listaPicks      = <String>[];
    var listaPicksReenv = <String>[];
    final revisa = [lasListas, lasListasReenv];
    for (final que in revisa){
      for (final i in que) {

        var pick = '${i.uHBTCodAlistamient}:::${i.docEntry}:::${i.docNum}:::${i.docDate}:::${i.cardCode}:::${i.cardName}:::${i.slpCode}:::${i.extraMonth}:::${i.extraDays}:::${i.groupNum}:::${i.docType}:::${i.series}:::${i.project}:::${i.numAtCard}:::${i.docTotal}:::${i.discPrcnt}:::${i.checked}:::${i.comentario}:::${i.esBase}:::${i.credito}:::${i.prontoPago}:::${i.canalComercial}:::${i.sistemaOrigen}+++';

        var products = '';
        if (i.detalle != null || i.detalle != []) {
          for (var deta in i.detalle!) {

            var pro = '${deta.docEntry}***${deta.itemCode}***${deta.dscription}***${deta.slpCode}***${deta.docNum}***${deta.whsCode}***${deta.ocrCode}***${deta.baseType}***${deta.baseEntry}***${deta.baseLine}***${deta.lineNum}***${deta.taxCode}***${deta.limit}***${deta.quantity}***${deta.price}***${deta.vatPrcnt}***${deta.discPrcnt}***${deta.lineTotal}***${deta.gTotal}***${deta.priceAfVat}***${deta.subTotal}***${deta.vatSum}***${deta.comentarioRuta}***${deta.tax}***${deta.descu}***${deta.taxOnly}***${deta.ean}';

            products = products == '' ?
            pro :
            '$products|||$pro';
          }
          pick = pick + products;
          que == lasListas ? listaPicks.add(pick) : listaPicksReenv.add(pick);
        } else {
          var pick = '';
          que == lasListas ? listaPicks.add(pick) : listaPicksReenv.add(pick);
        }
      }
    }
    await boxPick.put('listaPicks', listaPicks);
    await boxPickReenv.put('listaReenv', listaPicksReenv);
    notifyListeners();
  }

  ///OBTIENE IMAGEN DESDE UNA FUENTE DETERMINADA CÁMARA O GALERÍA
  Future<void> laImagen(String from) async {

    XFile ? data;
    final picker = ImagePicker();

    switch (from) {
      case 'camara': {
        await picker.pickImage(source: ImageSource.camera, imageQuality: calidadImgs).then(
          (v) => v != null ? data = v : null

        );
      }
      break;
      case 'galery': {
        await picker.pickImage(source: ImageSource.gallery, imageQuality: calidadImgs).then(
          (v) => v != null ? data = v : null
        );
      }
      break;
      default : null;
    }
    laImage = data;
    notifyListeners();
  }


  //=================================================================================
  //=================================================================================
  //TODO:============================== SOLO VOUCHERS ===============================
  //=================================================================================
  //=================================================================================

  bool esEfectivo() => tempVoucher.banco == 'Efectivo';
  bool esNota() => tempVoucher.banco == 'Nota Crédito';

  void setDocuNota(String data) {
    docuNota = data;
    if (data == '') {
      valorDocu = 0;
    }
    for (final i in listaDocusValor) {
      if (i.cardCode == data) {
        valorDocu = i.totalFacturas!.round();
        break;
      }
    }
    notifyListeners();
  }

  Future<void> defineNumero(BuildContext context, FocusNode refNode, FocusNode valorNode) async {
    if (esNota()) {
      if (docuNota != '') {
        tempVoucher.valor = '';
        await consultaNota().then((v){
          Timer(const Duration(milliseconds: 300), (){
            if (v.status == 'success') {
              tempVoucher.valor = '${v.saldoNota}';
              mostrarAlerta(v.message!, context);
            } else {
              mostrarAlerta(v.message!, context);  
            }
          });
        });
        refNode.unfocus();
        cambiar(false);
      } else {
        mostrarAlerta('Elija un documento', context);
        cambiar(false);
      }
    } else {
      cambiar(false);
      valorNode.requestFocus();
    }
    notifyListeners();
  }

  void modificaNotaDrop(String ? data) {
    if ([null, ''].contains(data)) {
      dropDocusTemp = dropDocus;
    } else {
      dropDocusTemp = [];
      for (final i in dropDocus) {
        if (i.label.contains(data!)) {
          dropDocusTemp.add(i);
        }
      }
    }
    notifyListeners();
  }

  void setVouPendientes(bool data) {
    pendientes = data;
    notifyListeners();
  }

  void resetDiasAtras() {
    diasAtras = 0;
    notifyListeners();
  }

  ///MODIFICA LA VARIABLE DIAS ATRÁS
  void cambiarDias(bool suma) {
    suma ? diasAtras++ : diasAtras--;
    notifyListeners();
    guardaDatoVouch('fecha', fechaFinal(true));
  }

  void setPendientes(double valor, String picks, String sistema, List<ValorFacturas> docus) {
    valorPendiente     = valor;
    pickingsPendientes = picks;
    sistemaPendientes  = sistema;
    listaDocusValor    = docus;
    notifyListeners();
    pendientesHive(true);
  }
  
  Future<void> pendientesHive(bool guarda) async {
    if (guarda) {
      await boxVouchPend.put('valorPendiente', ['$valorPendiente:::$pickingsPendientes:::$sistemaPendientes']);
      var docus = <String>[];
      for (final i in listaDocusValor) {
        docus.add('${i.cardCode}:::${i.totalFacturas}');
      }
      await boxVouchPend.put('docuValor', docus);
    } else {
      final valor   = boxVouchPend.get('valorPendiente')![0].split(':::')[0];
      final picks   = boxVouchPend.get('valorPendiente')![0].split(':::')[1];
      final sistema = boxVouchPend.get('valorPendiente')![0].split(':::')[2];
      final docus   = boxVouchPend.get('docuValor')!;
      valorPendiente     = double.parse(valor);
      pickingsPendientes = picks;
      sistemaPendientes  = sistema;
      listaDocusValor    = [];
      for (final i in docus) {
        final este = i.split(':::');
        listaDocusValor.add(ValorFacturas(
          cardCode      : este[0],
          totalFacturas : double.parse(este[1])
        ));
      }
    }
    notifyListeners();
  }

  bool comparoVouch() {
    var hay = false;

    for (final i in estosComprobantes) {
      if (i.numero == tempVoucher.numero) {
        hay = (
          i.original == tempVoucher.original &&
          i.valorAnterior == tempVoucher.valorAnterior &&
          i.banco == tempVoucher.banco &&
          i.numero == tempVoucher.numero &&
          i.valor == tempVoucher.valor &&
          i.fecha == tempVoucher.fecha &&
          i.observaciones == tempVoucher.observaciones
        );
        break;
      }
    }

    return hay;
  }

  void quiereAgregarVoucher(Comprobante ? data) {
    dropBancos = [];
    
    for (final i in listaBancos) {
      if (i.banco!.contains('Nota Crédito')) {
        if (lasListas.any((e) => e.esBase!) || sistemaPendientes == 'BASE') {
          dropBancos.add(DropdownMenuEntry<String>(label: i.banco!, value:i.banco!));
          void agrego(List<ValorFacturas> docus) {
            docuNota = '';
            valorDocu = 0;
            dropDocus = [];
            for (final docu in docus) {
              dropDocus.add(DropdownMenuEntry<String>(label: docu.cardCode!, value:docu.cardCode!));
            }
            dropDocusTemp = dropDocus;
          }
          if (pendientes) {
            if (sistemaPendientes == 'BASE') {
              agrego(listaDocusValor);
            }
          } else {
            if (lasListas.any((e) => e.esBase!)) {
              final estos = <ValorFacturas>[];
              for (final factu in lasListas) {

                if (estos.any((e) => e.cardCode == factu.cardCode)) {
                  for (var drop in estos) {
                    if (drop.cardCode == factu.cardCode) {
                      final val = drop.totalFacturas! + totalFacturaActualConIva(factu.docEntry!);
                      drop.totalFacturas = val;
                    }
                    break;
                  }
                } else {
                  estos.add(ValorFacturas(
                    cardCode      : factu.cardCode,
                    totalFacturas : totalFacturaActualConIva(factu.docEntry!)*1
                  ));
                }

              }
              listaDocusValor = estos;
              agrego(estos);
            }
          }
        }
      } else {
        dropBancos.add(DropdownMenuEntry<String>(label: i.banco!, value:i.banco!));
      }
    }

    var losPicks = '';
    for (final i in lasListas) {
      if (!losPicks.contains(i.uHBTCodAlistamient!)) {
        if (losPicks.isEmpty) {
          losPicks = i.uHBTCodAlistamient!;
        } else {
          losPicks = '$losPicks,${i.uHBTCodAlistamient}';
        }
      }
    }

    tempVoucher = data != null ? Comprobante(
      valorAnterior : data.valorAnterior,
      original      : data.original,
      picking       : data.picking,
      numero        : data.numero,
      valor         : data.valor,
      imagen        : data.imagen,
      banco         : data.banco,
      fecha         : data.fecha,
      observaciones : data.observaciones,
    ) : Comprobante(
      picking: pendientes ? pickingsPendientes : losPicks,
      fecha: fechaFinal(false)
    );



    laImage = null;

    agregandoVouch = true;

    notifyListeners();
  }

  void cierroAgregarVouch(){
    agregandoVouch = false;
    tempVoucher = Comprobante();
    notifyListeners();
  }

  void eliminarImagen() {
    laImage = null;
    notifyListeners();
  }

  bool cuentaCash(String data, String numero) {
    var valor = 0;
    for(final i in estosComprobantes) {
      if (numero != '') {
        if (i.numero != numero && i.banco == 'Efectivo') {
          valor += int.parse(i.valor!);
        }
      } else {
        if (i.banco == 'Efectivo') {
          valor += int.parse(i.valor!);
        }
      }
    }
    return valor + int.parse(data) <= topeCash;
  }

  void informeImagenes(bool data) {
    buscandoFaltantes = data;
    notifyListeners();
  }


  void getVouchers() {

    var data = <String>[];
    var dato = <String>[];

    if (pendientes) {
      data = boxVouchPend.get('valorPendiente')![0].split(':::');
      dato = boxVouchPend.get('vouchers') ?? [];
      valorPendiente = double.parse(data[0]);
      pickingsPendientes = data[1];
    } else {
      dato = boxVouchers.get('vouchers') ?? [];
    }

    estosComprobantes = [];
    if (dato.isNotEmpty) {
      for (final i in dato) {
        final comp = i.split(':::');
        estosComprobantes.add(Comprobante(
          banco         : comp[0],
          fecha         : comp[1],
          imagen        : comp[2],
          numero        : comp[3],
          observaciones : comp[4],
          picking       : comp[5],
          valor         : comp[6],
          original      : comp[7],
          valorAnterior : comp[8],
        ));
      }
    }

    notifyListeners();
  }

  int cuentaVouch(String numero) {
    var valor = 0;
    
    for (final i in estosComprobantes) {
      if (i.numero != numero) {
        valor += int.parse(i.valor!);
      }
    }
    return valor;
  }

  void limpiarComp() async {
    estosComprobantes = [];
    if (pendientes) {
      await boxVouchPend.clear();
      valorPendiente     = 0;
      listaDocusValor    = [];
      pickingsPendientes = '';
      sistemaPendientes  = '';
    } else {
      await boxVouchers.delete('vouchers');
    }
    notifyListeners();
  }


  int totalPendienteActu() {
    int valor = 0;
    final dato = boxVouchers.get('vouchers') ?? [];
    if (dato.isNotEmpty) {
      for (final i in dato) {
        final comp = i.split(':::');
        valor += int.parse(comp[6]);
      }      
    }
    return valor;
  }

  int totalComprobantes() {
    var valor = 0;

    for (final i in estosComprobantes) {
      valor += int.tryParse(i.valor!)??0;
    }

    return valor;
  }

  int totalVouchPendientes() {
    var data = 0.0;
    if (boxVouchPend.get('valorPendiente') != null) {
      data = double.parse(boxVouchPend.get('valorPendiente')![0].split(':::')[0]);     
    }
    return data.round();
  }

  bool superaTope() {
    var pasa = false;
    return pasa;
  }

  int todoCash(String numero) {
    var valor = 0;
    for(final i in estosComprobantes) {
      if (numero != '') {
        if (i.numero != numero && i.banco == 'Efectivo') {
          valor += int.tryParse(i.valor!)??0;
        }
      } else {
        if (i.banco == 'Efectivo') {
          valor += int.parse(i.valor!);
        }
      }
    }
    return valor;
  }

  bool pasaEfectivo(String monto, String numero) {
    var valor = 0;

    for (final i in estosComprobantes) {
      if (numero != '') {
        if (i.numero != numero && i.banco == 'Efectivo') {
          valor += int.parse(i.valor!);
        }
      } else {
        if (i.banco == 'Efectivo') {
          valor += int.parse(i.valor!);
        }
      }
    }

    return valor + int.parse(monto) <= topeCash;
  }

  void actualizaDataVouch(String target, String ? dato) {
    switch (target) {
      case 'valor'         : tempVoucher.valor         = dato;
        break;
      case 'banco'         : tempVoucher.banco         = dato;
        break;
      case 'fecha'         : tempVoucher.fecha         = dato;
        break;
      case 'numero'        : tempVoucher.numero        = dato;
        break;
      case 'imagen'        : tempVoucher.imagen        = dato;
        break;
      case 'observaciones' : tempVoucher.observaciones = dato;
        break;
      default: null;
    }
    notifyListeners();
  }

  void updateVouch() {
    for (final i in estosComprobantes) {
      if (i.numero == tempVoucher.original) {
        i.original      = tempVoucher.numero;
        i.valorAnterior = tempVoucher.valor;
        i.valor         = tempVoucher.valor;
        i.banco         = tempVoucher.banco;
        i.fecha         = tempVoucher.fecha;
        i.numero        = tempVoucher.numero;
        i.imagen        = tempVoucher.imagen;
        i.picking       = tempVoucher.picking;
        i.observaciones = tempVoucher.observaciones ?? 'Ninguna';
        break;
      }
    }
    agregandoVouch = false;
    tempVoucher = Comprobante();
    notifyListeners();
    registroCompHive();
  }

  void guardoVouch() {
    estosComprobantes.add(Comprobante(
      original      : tempVoucher.numero,
      valorAnterior : tempVoucher.valor,
      picking       : tempVoucher.picking,
      numero        : tempVoucher.banco == 'Nota Crédito' ? 'NC${tempVoucher.numero}' : tempVoucher.numero,
      valor         : tempVoucher.valor,
      imagen        : tempVoucher.imagen,
      banco         : tempVoucher.banco,
      fecha         : tempVoucher.fecha,
      observaciones : tempVoucher.observaciones ?? 'Ninguna',
    ));
    agregandoVouch = false;
    tempVoucher = Comprobante();
    notifyListeners();
    registroCompHive();
  }

  void registroCompHive() async {
    var estos = <String>[];

    if (estosComprobantes.isNotEmpty) {
      for (final i in estosComprobantes) {
        estos.add('${i.banco}:::${i.fecha}:::${i.imagen}:::${i.numero}:::${i.observaciones ?? 'Ninguna'}:::${i.picking}:::${i.valor}:::${i.original}:::${i.valorAnterior}');
      }
      if (pendientes) {
        await boxVouchPend.put('vouchers', estos);
      } else {
        await boxVouchers.put('vouchers', estos);
      }
    } else {
      if (pendientes) {
        await boxVouchPend.delete('vouchers');
      } else {
        await boxVouchers.delete('vouchers');
      }
    }

  }

  void voyAmostrar(String url) {
    verImage = url.isNotEmpty;
    queImagen = url;
    notifyListeners();
  }

  void mostrarImagen(bool data, String url) {
    queImagen = url;
    verImage = data;
    notifyListeners();
  }

  ///ELIMINA VOUCHER DE LA LISTA DE VOUCHERS Y LA FOTO DE CLOUDINARY
  void eliminaVoucher(String data) {
    estosComprobantes.removeWhere((e) => e.original == data);
    notifyListeners();
    registroCompHive();
  }

  void setTopeCash(int data) {
    topeCash = data;
    notifyListeners();
  }


  String fechaFinal(bool menos) {
    final fechaMostrar = DateTime.now().subtract(Duration(days: menos ? diasAtras : 0));
    return '${fechaMostrar.year}-${fechaMostrar.month}-${fechaMostrar.day}';
  }

  String fechaFinalExtendida() {
    final fechaMostrar = DateTime.now();
    final months = ['Ene','Feb','Mar','Abr','May','Jun','Jul','Ago','Sep','Oct','Nov','Dic'];
    return '${fechaMostrar.day}${months[fechaMostrar.month-1]}${fechaMostrar.year.toString().substring(2)}_${fechaMostrar.hour}${fechaMostrar.minute}${fechaMostrar.second}';
  }

  //=================================================================================
  //=================================================================================
  //=================================================================================
  //=================================================================================
  //=================================================================================
  

  ///SE AGREGA COMENTARIO A UNA FACTURA
  void guardaComentario() {
    for (final esta in lasListas) {
      if (esta.docEntry == productSelect.docEntry) {
        for (final este in esta.detalle!) {
          if (este.itemCode == productSelect.itemCode) {
            este.comentarioRuta = razonFaltante;
            break;
          }
        }
        break;
      }
    }
    notifyListeners();
  }

  void esProntoPago(String docEntry, bool esONo) {
    for (final esta in lasListas) {
      if (esta.esBase! &&  esta.docEntry == docEntry) {
        esta.prontoPago = esONo;
        break;        
      }
    }
    notifyListeners();
  }

  void listaComentarios(String ? filtro) {
    listaComentaTmp = [];
    if (filtro != '' || filtro != null) {
      for (var i=1 ; i <= listaComenta.length ; i++) {
        final texto = '${listaComenta[i-1].codComentario!}|${listaComenta[i-1].comentario!}';
        final check = '$i. ${texto.toLowerCase()}';
        if (check.contains(filtro!.toLowerCase())) {
          listaComentaTmp.add([i,texto]);
        }
      }
    } else {
      for (var i=1 ; i < listaComenta.length ; i++) {
        listaComentaTmp.add([i,'${listaComenta[i-1].codComentario!}|${listaComenta[i-1].comentario!}']);
      }
    }
    if (!estaFactura().detalle!.every((e) => e.quantity == '0')) {
      listaComentaTmp.removeWhere((e) => ['3','4','5','8','7','13','15'].contains(e[1].split('|')[0]));
    }
    notifyListeners();
  }

  void esteProducto(Detalle data) {
    productSelect = data;
    notifyListeners();
  }

  bool muchosDevos() {
    var detas = <Detalle>[];
    if (lasListas.any((e) => e.docEntry == factActu.split('|')[0])) {
      for (final i in lasListas) {
        if (i.docEntry == factActu.split('|')[0]) {
          detas = i.detalle!.where((e) => e.quantity != e.limit).toList();
          break;
        }
      }
    }
    return detas.length > 1;
  }

  void cambiaConTodas(bool data) {
    conTodas = data;
    notifyListeners();
  }

  void editaComenta(String data) {
    razonFaltante = razonFaltante == data ? '' : data;
    notifyListeners();
  }

  void setCancela(bool data) {
    cancelaRazon = data;
    notifyListeners();
  }

  void cambiaSaliendo(bool data) {
    saliendo = data;
    notifyListeners();
  }

  void piensaEnviar(bool data) {
    estoyEnviando = data;
    notifyListeners();
  }

  void queEnvia(String data) {
    queEnvio = data;
    notifyListeners();
  }

  void piensaSalir(bool data) {
    preguntaSale = data;
    notifyListeners();
  }

  void guardaPickingsDB (PickingsEntregados data) {
    pickingsOnDB = data.data!;
    notifyListeners();
  }

  void guardaFacturasDB (List<DatoFactura> data) {
    facturasOnDB = [];
    for (final i in data) {
      // print(i.docEntry);
      facturasOnDB.add(i);
    }
    notifyListeners();
  }

  void guardaDetallesDB (List<DataDetalle> data) {

    detallesOnDB = [];

    for (final d in data) {
      var docNum = '';
      for (final i in facturasOnDB) {
        if (i.docEntry == d.docEntry) {
          docNum = i.docNum!;
        }
      }
      final duda  = d.cantdev! == '0';
      detallesOnDB.add(
        DataDetalle(
          id                 : d.id,
          docEntry           : d.docEntry,
          docNum             : docNum,
          itemCode           : d.itemCode,
          quantity           : d.quantity,
          limit              : d.cantdev,
          cantdev            : d.cantdev,
          total              : d.total,
          uHBTCodAlistamient : d.uHBTCodAlistamient,
          description        : d.description,
          createdAt          : d.createdAt,
          updatedAt          : d.updatedAt,
          idOrin             : d.idOrin,
          estado             : '${duda ? 1 : 0}',
          estadoIni          : '${duda ? 1 : 0}',
          falta              : '0',
          muestra            : false,
          deta               : false,
          detas              : false,
          razon              : false,
          verLista           : false,
        )
      );
    }

    notifyListeners();
    // modificaFacturas();
    listasPorConductor();
  }

  void guardaCombosDB (RtaCombo data) {
    combosOnDB = data.combos!;
    notifyListeners();
  }


  void cambiaActu(bool data) {
    actualizando = data;
    notifyListeners();
  }


//--------------------------------------------
//--------------------------------------------
//--------------------------------------------
//--------------------------------------------



  void limpiaCorregir() {
    pickEditar       = LosData();
    vouchEditar      = [];
    factusEditar     = [];
    detasEditar      = [];
    detasReensEditar = [];
  }

  void pickCorregir(LosData data) {
    pickEditar = data;
    notifyListeners();
  }

  void factusCorregir(FactusEdit data) {
    factusEditar = data.factus!;
    for (final i in factusEditar) {
      i.agregada = false;
    }
    notifyListeners();
  }

  void detasCorregir(DetasEdit data) {
    detasEditar = data.items!;
    for (final i in detasEditar) {
      i.origin   = i.total;
      i.agregado = false;
    }
    notifyListeners();
  }

  void reensCorregir(ReensEdit data) {
    reensEditar = data.reens!;
    for (final i in reensEditar) {
      i.agregada = false;
    }
    notifyListeners();
  }

  void detasReensCorregir(DetasReensEdit data) {
    detasReensEditar = data.detasReens!;
    for (final i in detasReensEditar) {
      i.origin   = i.total;
      i.agregado = false;
    }
    notifyListeners();
  }

  void guardaVouch(List<Comps> data) {
    vouchEditar = data;
    notifyListeners();
  }

  void setFactu(String data) {
    estaFactu = data;
    notifyListeners();
  }

  bool fueEntregada(String docEntry) {
    var rta = false;
    for (final laFactu in factusEditar) {
      if (laFactu.docEntry == docEntry) {
        if (pickEditar.sistema == 'BASE') {
          rta = laFactu.totalPricefact != '0' && laFactu.creditoFactura != '0.00';
        } else {
          rta = laFactu.totalPricefact != '0';
        }
        break;
      }
    }
    return rta;
  }

  void muestraNom(String ? data) {
    if (data == null) {
      queNoms = [];
    } else if (queNoms.contains(data)) {
      queNoms.removeWhere((e) => e == data);
    } else {
      queNoms.add(data);
    }
    notifyListeners();
  }

  void quieroFiltrar(bool data) {
    piensaFiltrar = data;
    filtraControl.clear();
    if (data) {
      filtraNode.requestFocus();
    } else {
      filtraNode.unfocus();
    }
    notifyListeners();
  }

  void estoyFiltrando(String data) {
    if (data == '') {
      factusEditarCopy = factusEditar;
    } else {
      factusEditarCopy = [];
      for (final i in factusEditar) {
        if (i.docNum!.contains(data) || i.cardCode!.contains(data)) {
          factusEditarCopy.add(i);
        }
      }
    }
    notifyListeners();
  }

  void setDetasEditar(String docEntry) {
    var estosDetas = detasEditar.where((e) => e.docEntry == docEntry);
    if (estosDetas.every((e) => e.total == e.quantity)) {
      for (final i in estosDetas) {
        i.total = '0';
        i.cantdev = i.quantity;
      }
    } else {
      for (final i in estosDetas) {
        i.total = i.quantity;
        i.cantdev = '0';
      }
    }
    notifyListeners();
  }

  bool esTodoCeroEditar(String docEntry) {
    var estosDetas = detasEditar.where((e) => e.docEntry == docEntry);
    return estosDetas.every((e) => e.total == '0');
  }

  void estoyFiltrandoDetas(String data) {
    if (data == '') {
      detasEditarCopy = detasEditar;
    } else {
      detasEditarCopy = [];
      for (final i in detasEditar) {
        if (i.itemCode!.contains(data) || i.description!.contains(data)) {
          detasEditarCopy.add(i);
        }
      }
    }
    notifyListeners();
  }

  void modificaCantsCorregir(int cant, String itemCode) {
    for (final esteItem in detasEditar) {
      if (esteItem.itemCode == itemCode && esteItem.docEntry == estaFactu.split('|').last) {
        var quant = int.parse(esteItem.total!);
        var limit = int.parse(esteItem.quantity!);
        if (quant + cant > limit) {
          esteItem.total = '$limit';
          esteItem.cantdev = '0';
        } else if (quant + cant < 0) {
          esteItem.total = '0';
          esteItem.cantdev = '$limit';
        } else {
          esteItem.total = '${quant + cant}';
          esteItem.cantdev = '${limit-int.parse(esteItem.total!)}';
        }        
      }
      break;
    }
    notifyListeners();
  }

  void setCantsCorregir(int cant, String itemCode) {
    for (final esteItem in detasEditar) {
      if (esteItem.itemCode == itemCode && esteItem.docEntry == estaFactu.split('|').last) {
        var limit = int.parse(esteItem.quantity!);
        if (cant > limit) {
          esteItem.total = '$limit';
          esteItem.cantdev = '0';
        } else if (cant < 0) {
          esteItem.total = '0';
          esteItem.cantdev = '$limit';
        } else {
          esteItem.total = '$cant';
          esteItem.cantdev = '${limit-cant}';
        }
        break;
      }
    }
    notifyListeners();
  }

  void preparaEditarCant(String data) {
    asignaNode.unfocus();
    asignaControl.clear();
    asignaEditDeta = '';
    notifyListeners();
    quieroEditarCant(data);
  }

  void quieroEditarCant(String data) {
    asignaEditDeta = data;
    notifyListeners();
  }

  void cambiaPreguntaReenv(bool data, String texto, bool regresa) {
    preguntaReen = data;
    cualReen     = texto;
    regresaReen  = regresa;
    notifyListeners();
  }

  bool noTieneDiferencias(String docEntry) {
    final losDetas = detasEditar.where((e) => e.docEntry == docEntry);
    return losDetas.every((e) => e.total == e.origin);
  }

  bool esElOriginal(String itemcode, String docEntry) {
    final elDeta = detasEditar.where((e) => e.itemCode == itemcode && e.docEntry == docEntry);
    return elDeta.every((e) => e.total == e.origin);
  }

  bool tieneDevs(String docEntry) {
    final sonEstas = detasEditar.where((e) => e.docEntry == docEntry);
    return sonEstas.any((e) => int.parse(e.total!) < int.parse(e.quantity!));
  }

  bool buscaDiferencias() {
    return detasEditar.any((e) => e.total != e.origin) ||
    factusEditar.any((e) => e.agregada!) ||
    reensEditar.any((e) => e.agregada!);
  }

  void reenviarFactura() {

    final elEntry = cualReen.split('|')[1];
    var detas      = <LosItems>[];
    var facts      = <Factus>[];
    var detasReens = <DetasReens>[];
    var factsReens = <Reens>[];

    if (!regresaReen) {
      detas = detasEditar.where((e) => e.docEntry == elEntry).toList();
      facts = factusEditar.where((e) => e.docEntry == elEntry).toList();
    } else {
      detasReens = detasReensEditar.where((e) => e.docEntry == elEntry).toList();
      factsReens = reensEditar.where((e) => e.docEntry == elEntry).toList();
    }

    if (!regresaReen) {
      for (final i in detas) {
        detasReensEditar.add(DetasReens(
          docEntry           : i.docEntry,
          docNum             : i.docNum,
          itemCode           : i.itemCode,
          quantity           : i.quantity,
          cantdev            : i.cantdev,
          total              : i.total,
          origin             : i.origin,
          uHBTCodAlistamient : i.uHBTCodAlistamient,
          description        : i.description,
          idOrin             : i.idOrin,
          estado             : i.estado,
          comentarioRuta     : i.comentarioRuta,
          estadoDev          : i.estadoDev,
          price              : i.price,
          discPrcnt          : i.discPrcnt,
          whsCode            : i.whsCode,
          slpCode            : i.slpCode,
          ocrCode            : i.ocrCode,
          baseType           : i.baseType,
          baseEntry          : i.baseEntry,
          baseLine           : i.baseLine,
          taxCode            : i.taxCode,
        ));
      }
      for (final i in facts) {
        reensEditar.add(Reens(
          uHBTCodAlistamient : i.uHBTCodAlistamient,
          docEntry           : i.docEntry,
          docNum             : i.docNum,
          comments           : i.comments,
          valorInicialfact   : i.valorInicialfact,
          valorDevueltofact  : i.valorDevueltofact,
          totalPricefact     : i.totalPricefact,
          idUser             : i.idUser,
          discPrcnt          : i.discPrcnt,
          docType            : i.docType,
          docDate            : i.docDate,
          cardCode           : i.cardCode,
          numAtCard          : i.numAtCard,
          slpCode            : i.slpCode,
          series             : i.series,
          shipToCode         : i.shipToCode,
          project            : i.project,
          cashAcct           : i.cashAcct,
          descargado         : i.descargado,
          agregada           : !i.agregada!,
        ));
      }
    } else {
      for (final i in detasReens) {
        detasEditar.add(LosItems(
          docEntry           : i.docEntry,
          docNum             : i.docNum,
          itemCode           : i.itemCode,
          quantity           : i.quantity,
          cantdev            : i.cantdev,
          total              : i.total,
          origin             : i.origin,
          uHBTCodAlistamient : i.uHBTCodAlistamient,
          description        : i.description,
          idOrin             : i.idOrin,
          estado             : i.estado,
          comentarioRuta     : i.comentarioRuta,
          estadoDev          : i.estadoDev,
          price              : i.price,
          discPrcnt          : i.discPrcnt,
          whsCode            : i.whsCode,
          slpCode            : i.slpCode,
          ocrCode            : i.ocrCode,
          baseType           : i.baseType,
          baseEntry          : i.baseEntry,
          baseLine           : i.baseLine,
          taxCode            : i.taxCode,
        ));
      }
      for (final i in factsReens) {
        factusEditar.add(Factus(
          uHBTCodAlistamient : i.uHBTCodAlistamient,
          docEntry           : i.docEntry,
          docNum             : i.docNum,
          comments           : i.comments,
          valorInicialfact   : i.valorInicialfact,
          valorDevueltofact  : i.valorDevueltofact,
          totalPricefact     : i.totalPricefact,
          idUser             : i.idUser,
          discPrcnt          : i.discPrcnt,
          docType            : i.docType,
          docDate            : i.docDate,
          cardCode           : i.cardCode,
          numAtCard          : i.numAtCard,
          slpCode            : i.slpCode,
          series             : i.series,
          shipToCode         : i.shipToCode,
          project            : i.project,
          cashAcct           : i.cashAcct,
          descargado         : i.descargado,
          agregada           : !i.agregada!,
        ));
      }
    }

    if (!regresaReen) {
      detasEditar.removeWhere ((e) => e.docEntry == elEntry);
      factusEditar.removeWhere((e) => e.docEntry == elEntry);
    } else {
      detasReensEditar.removeWhere ((e) => e.docEntry == elEntry);
      reensEditar.removeWhere((e) => e.docEntry == elEntry);
    }
    notifyListeners();
    cambiaPreguntaReenv(false, '', false);
  }

  int totalIniEditar() {
    double miTotal = 0.0;
    for (final i in detasEditar) {
      final cant  = int.parse(i.quantity!);
      final price = double.parse(i.price!);
      final elIva = double.parse(i.vatPrcnt!) / 100;
      final preIva = cant * price * elIva;

      miTotal += (cant * price) + preIva;
    }
    return miTotal.round();
  }

  int totalDevEditar() {
    double miTotal = 0.0;
    for (final i in detasEditar) {
      final cant  = int.parse(i.cantdev!);
      final price = double.parse(i.price!);
      final elIva = i.taxCode!.contains('19') ? 0.19 : i.taxCode!.contains('5') ? 0.05 : 0;
      final preIva = cant * price * elIva;

      miTotal += (cant * price) + preIva;
    }
    return miTotal.round();
  }

  int totalEditar() {
    double miTotal = 0.0;
    for (final i in detasEditar) {
      final cant  = int.parse(i.total!);
      final price = double.parse(i.price!);
      final elIva = i.taxCode!.contains('19') ? 0.19 : i.taxCode!.contains('5') ? 0.05 : 0;
      final preIva = cant * price * elIva;
  
      final descu = factusEditar.firstWhere((e) => e.docEntry == i.docEntry).prontoPago == 1 ? 0.98 : 1;

      miTotal += (cant * price * descu) + preIva;
    }
    return miTotal.round();
  }

  int totalIniFactuEditar(String docEntry) {
    double miTotal = 0.0;
    final losDetas = detasEditar.where((e) => e.docEntry == docEntry);
    for (final i in losDetas) {
      final cant  = int.parse(i.quantity!);
      final price = double.parse(i.price!);
      final elIva = i.taxCode!.contains('19') ? 0.19 : i.taxCode!.contains('5') ? 0.05 : 0;
      final preIva = cant * price * elIva;

      miTotal += (cant * price) + preIva;
    }
    return miTotal.round();
  }

  int totalDevFactuEditar(String docEntry) {
    double miTotal = 0.0;
    final losDetas = detasEditar.where((e) => e.docEntry == docEntry);
    for (final i in losDetas) {
      final cant  = int.parse(i.cantdev!);
      final price = double.parse(i.price!);
      final elIva = i.taxCode!.contains('19') ? 0.19 : i.taxCode!.contains('5') ? 0.05 : 0;
      final preIva = cant * price * elIva;

      miTotal += (cant * price) + preIva;
    }
    return miTotal.round();
  }

  int totalFactuEditar(String docEntry) {
    double miTotal = 0.0;
    final losDetas = detasEditar.where((e) => e.docEntry == docEntry);
    for (final i in losDetas) {
      final cant  = int.parse(i.total!);
      final price = double.parse(i.price!);
      final elIva = i.taxCode!.contains('19') ? 0.19 : i.taxCode!.contains('5') ? 0.05 : 0;
      final preIva = cant * price * elIva;

      final descu = factusEditar.firstWhere((e) => e.docEntry == i.docEntry).prontoPago == 1 ? 0.98 : 1;

      miTotal += (cant * price * descu) + preIva;
    }
    return miTotal.round();
  }

  int totalCreditoEditar() {
    double miTotal = 0.0;
    for (final i in factusEditar) {
      if (i.creditoFactura != '0.00') {
        for (final j in detasEditar) {
          if (j.docEntry == i.docEntry) {
            final cant = int.parse(j.total!);
            final price = int.parse(j.price!);
            final elIva = j.taxCode!.contains('19') ? 0.19 : j.taxCode!.contains('5') ? 0.05 : 0;
            final preIva = cant * price * elIva;
            miTotal += (cant * price) + preIva;
          }
        }
      }
    }
    return miTotal.round();
  }

  int totalDescuentosEditar() {
    double miTotal = 0.0;
    for (final i in factusEditar) {
      if (i.prontoPago == 1) {
        for (final j in detasEditar) {
          if (j.docEntry == i.docEntry) {
            final cant = int.parse(j.total!);
            final price = int.parse(j.price!);
            miTotal += (cant * price * 0.02);
          }
        }
      }
    }
    return miTotal.round();
  }

  int totalDescuFactuEditar(String docEntry) {
    double miTotal = 0.0;

    for (final j in detasEditar) {
      if (j.docEntry == docEntry) {
        final cant = int.parse(j.total!);
        final price = int.parse(j.price!);
        miTotal += (cant * price * 0.02);
      }
    }

    return miTotal.round();
  }

  int totalCrediFactuEditar(String docEntry) {
    double miTotal = 0.0;

    for (final j in detasEditar) {
      if (j.docEntry == docEntry) {
        final cant = int.parse(j.total!);
        final price = int.parse(j.price!);
        final elIva = j.taxCode!.contains('19') ? 0.19 : j.taxCode!.contains('5') ? 0.05 : 0;
        final preIva = cant * price * elIva;
        miTotal += (cant * price) + preIva;
      }
    }

    return miTotal.round();
  }

//--------------------------------------------
//--------------------------------------------
//--------------------------------------------
//--------------------------------------------



  void mostrarFoto (String data) {
    queFoto = queFoto == data ? '' : data;
    notifyListeners();
  }

  void listaFactTmp(String data) {
    facturasOnDBTmp = [];
    for (final i in facturasOnDB) {
      if (i.uHBTCodAlistamient == data) {
        facturasOnDBTmp.add(i);
      }
    }
    notifyListeners();
  }

  Future vaciarListaTmp() async {
    detallesOnDBTmp = [];
    notifyListeners();
  }

  ///CREA UNA LISTA TEMPORAL DE DETALLES
  void listaDetTmp(String pick) {
    detallesOnDBTmp.clear();
    pickActual(pick);
    for (final i in detallesOnDB) {
      if (i.uHBTCodAlistamient == pick) {
        if (detallesOnDBTmp.any((e) => e.itemCode == i.itemCode)) {
          final data    = detallesOnDBTmp.firstWhere((e) => e.itemCode == i.itemCode);
          final limit   = int.parse(i.limit!) + int.parse(data.limit!);
          final devT    = int.parse(data.cantdev!) + int.parse(i.cantdev!);
          final elT     = int.parse(data.total!) + int.parse(i.total!);
          data.cantdev  = devT > limit ? '$limit' : '$devT';
          data.total    = '$elT';
          data.quantity = '${int.parse(data.quantity!) + int.parse(i.quantity!)}';
          data.limit    = data.cantdev;
          data.falta    = '0';
          data.docNum   = !data.docNum!.contains(i.docNum!) ? '${data.docNum!},${i.docNum!}' : data.docNum;
        } else {
          i.limit  = i.cantdev;
          i.falta  = '0';
          detallesOnDBTmp.add(i);
        }
      }
    }
    notifyListeners();
  }

  void cambiaEstadoDetalle(DataDetalle deta) {
    deta.estado = deta.estado == '0' ? '1' : '0';
    if (deta.estado == '1') {
      deta.razon = false;
    }
    notifyListeners();
  }

  void preguntaRazon(DataDetalle ? deta) {
    if (deta == null) {
      final elDeta = estosDetalles.firstWhere((e) => e.detas!);
      for (final c in elConductor.comentarios!) {
        if (c.itemCode == elDeta.itemCode) {
          c.comentario = '';
        }
      }
      for (final i in estosDetalles) {
        if (i.detas!) {
          i.estado   = '0';
          i.detas    = false;
          i.verLista = false;
          i.razon    = false;
          break;
        }
      }
    } else {
      deta.detas = true;
    }
    notifyListeners();
  }

  void terminaPregunta (DataDetalle deta) {
    deta.detas = false;
    deta.razon = true;
    notifyListeners();
  }

  void changeSize(double height, double width, bool data) {
    cambiaSize(true);
    if (data) {
      elSizeH += height;
      elSizeW += width;
    } else {
      elSizeH -= height;
      elSizeW -= width;
      modifyFiltro('');
    }
    notifyListeners();
  }

  void changeSizeDetas(double height, double width, bool data) {
    cambiaSizeDetas(true);
    if (data) {
      elSizeHDetas += height;
      elSizeWDetas += width;
    } else {
      elSizeHDetas -= height;
      elSizeWDetas -= width;
      modifyFiltro('');
    }
    notifyListeners();
  }

  void cambiaSizeDetas(bool data) {
    resizeBuscarDetas = data;
    notifyListeners();
  }

  void cambiaSize(bool data) {
    resizeBuscar = data;
    notifyListeners();
  }

  void modifyListaConductores(String data) {
    var otrosCondu = <PorTransportador>[];
    // if (data == '' || !porConductor.any((e) => e.picks!.contains(data))) {
    if (data == '') {
      otrosCondu = porConductor;
    } else {
      for (var condu in porConductor) {
        if (condu.picks!.any((e) => e.contains(data)) || condu.nombre!.contains(data)) {
          otrosCondu.add(condu);
        }
      }
    }
    porConductorTmp = otrosCondu;
    notifyListeners();
  }

  void modifyFiltro(String data) {
    detallesOnDBTmp.clear();
    if (data != '' && facturasOnDB.isNotEmpty) {
      for (final i in detallesOnDB) {
        final docNum = facturasOnDB.firstWhere((e) => e.docEntry == i.docEntry).docNum;
        if (
          docNum!.toLowerCase().contains(data) ||
          i.itemCode!.toLowerCase().contains(data) ||
          i.description!.toLowerCase().contains(data.toLowerCase())
        ) {
          if (detallesOnDBTmp.any((e) => e.itemCode == i.itemCode)) {
            final data = detallesOnDBTmp.firstWhere((e) => e.itemCode == i.itemCode);
            data.cantdev  = '${int.parse(data.cantdev!) + int.parse(i.cantdev!)}';
            data.total    = '${int.parse(data.total!) + int.parse(i.total!)}';
            data.quantity = '${int.parse(data.quantity!) + int.parse(i.quantity!)}';
            data.limit    = data.cantdev;
            data.falta    = '0';
            data.docNum   = '${data.docNum!},$docNum';
          } else {
            i.docNum = docNum;
            i.limit  = i.cantdev;
            i.falta  = '0';
            detallesOnDBTmp.add(i);
          }
        }
      }
    } else {
      listaDetTmp(pickActu);
    }
    notifyListeners();
  }

  bool preguntarFull(DataDetalle deta) => detallesFull ? int.parse(deta.cantdev!) >= 0 : int.parse(deta.cantdev!) > 0;

  Future limpiarTodo() async {
    await Future.delayed(const Duration(milliseconds: 300));
    lasListas = [];
    estosComprobantes = [];
    enRuta = false;
    granTotal();
    infoUsuario = ApiUser(token : '', user : User(placa: ''), message : '');
    await boxUser.deleteAll(boxUser.values);
    // eliminarPendientes();
    await boxPick.put('listaPicks',[]);
    await boxPickReenv.put('listaReenv',[]);
    await boxDetalles.put('detalles',[]);
    await boxVouchers.deleteAll(boxVouchers.keys);
    await boxVouchPend.deleteAll(boxVouchPend.keys);
    // totalVouchers = 0;
    await boxUser.clear();
    await boxPickReenv.clear();
    await boxPick.clear();
    await boxDetalles.clear();
    await boxVouchers.clear();
    notifyListeners();
  }

  Future limpiaPicks() async {
    await Future.delayed(const Duration(milliseconds: 200));
    lasListas = [];
    // losVoucher = [];
    estosComprobantes = [];
    lasListasReenv = [];
    enRuta = false;
    await boxPick.put('listaPicks',[]);
    await boxPickReenv.put('listaReenv',[]);
    await boxDetalles.put('detalles',[]);
    await boxVouchers.put('vouchers',[]);
    await boxVouchPend.put('vouchers',[]);
    // totalVouchers = 0;
    await boxPickReenv.clear();
    await boxPick.clear();
    await boxDetalles.clear();
    await boxVouchers.clear();
    await boxVouchPend.deleteAll(boxVouchPend.keys);
    await boxVouchPend.clear();
    notifyListeners();
    granTotal();
  }

  void cobrarFacurasSinCobrar(String pick) {

    for (final i in lasListas) {
      esteDocEntry('');
      if (!i.checked! && i.uHBTCodAlistamient == pick) {
        i.checked = true;
        for (final deta in i.detalle!) {
          deta.quantity = deta.limit;
        }
        if (i.esBase!) {
          if (i.groupNum! != '11') {
            i.credito = true;
            i.prontoPago = false;
          } else if (i.esBase! && !i.credito!) {
            esteDocEntry(i.docEntry!);
            revisaPronto(i.cardCode!);
          }
        }
      }
    }
    notifyListeners();
    granTotal();
    registrarEnHive();
  }

  bool todoCobrado(String pick) {
    return lasListas.where((e) => e.uHBTCodAlistamient == pick).every((e) {
      var data = false;
      if (e.checked!) {
        data = true;
      }
      return data;
    });
  }

  /// ASIGNA EL NÚMERO DE FACTURA QUE SE ESTÁ REVISANDO
  void queFactura(String data) {
    factActu = data;
    notifyListeners();
  }

  Data estaFactura() {
    var esta = Data();
    for (final fact in lasListas) {
      if (fact.docEntry == esteEntry) {
        esta = fact;
        break;
      }
    }
    return esta;
  }

  void crearListaDetalles(String docEntry) {
    for (final i in lasListas) {
      if (i.docEntry == docEntry) {
        productosActual = i.detalle!;
        break;   
      }
    }
    notifyListeners();
  }

  void enCeros() {
    final pregunta = productosActual.every((e) => e.quantity == '0');
    for (final i in productosActual) {
      i.quantity = pregunta ? i.limit : '0';
      i.subTotal = pregunta ? i.gTotal : '0';
      actualizaCant(i, int.parse(i.quantity!));
    }
    notifyListeners();
  }

  void quiereEditarVoucher(bool data) {
    agregandoVouch = data;
    notifyListeners();
  }

  void limpiaVouTempPendientes() {
    var quePicks = pickingsPendientes;

    tempVoucher = Comprobante(
      picking       : quePicks,
      banco         : '',
      fecha         : fechaFinal(true),
      imagen        : '',
      numero        : '',
      observaciones : 'Sin Observaciones',
      valor         : ''
    );

    laImage = null;

    notifyListeners();
  }

  void limpiaVouTemp() {
    var quePicks = '';
    for (final i in dividirPicks()) {
      quePicks = quePicks == '' ? i[0] : '$quePicks,${i[0]}';
    }

    tempVoucher = Comprobante(
      picking       : quePicks,
      banco         : '',
      fecha         : fechaFinal(true),
      imagen        : '',
      numero        : '',
      observaciones : 'Sin Observaciones',
      valor         : ''
    );

    laImage = null;

    notifyListeners();
  }

  void guardaDatoVouch(String target, String ? dato) {
    switch (target) {
      case 'pick'          : tempVoucher.picking       = dato;
        break;
      case 'valor'         : tempVoucher.valor         = dato;
        break;
      case 'banco'         : tempVoucher.banco         = dato;
        break;
      case 'fecha'         : tempVoucher.fecha         = dato ?? fechaFinal(false);
        break;
      case 'numero'        : tempVoucher.numero        = dato;
        break;
      case 'imagen'        : tempVoucher.imagen        = dato;
        break;
      case 'observaciones' : tempVoucher.observaciones = dato;
        break;
      default: null;
    }
    notifyListeners();
  }

  // void actualizaVouPendiente(String numero, Comprobante voucher) {
  //   for (final vou in listaVouPendientes) {
  //     if (vou.numero == numero) {
  //       vou.numero = voucher.numero;
  //       vou.valor = voucher.valor;
  //       vou.banco = voucher.banco;
  //       vou.observaciones = voucher.observaciones;
  //       vou.fecha = voucher.fecha;
  //       vou.imagen = voucher.imagen;
  //       break;
  //     }
  //   }
  //   notifyListeners();
  //   vouPendientesHive();
  // }

  void actualizaDatoVouch(String target, String ? dato) {
    switch (target) {
      case 'pick'          : editandoVouch.picking       = dato;
        break;
      case 'valor'         : editandoVouch.valor         = dato;
        break;
      case 'banco'         : editandoVouch.banco         = dato;
        break;
      case 'fecha'         : editandoVouch.fecha         = dato;
        break;
      case 'numero'        : editandoVouch.numero        = dato;
        break;
      case 'imagen'        : editandoVouch.imagen        = dato;
        break;
      case 'observaciones' : editandoVouch.observaciones = dato;
        break;
      default: null;
    }
    notifyListeners();
  }

  void muestraDetas(DataDetalle deta) {
    deta.deta = deta.deta == false ? true : false;
    notifyListeners();
  }

  void modificaDevoluTmp(DataDetalle detalle, bool data) {
    detalle.razon = false;
    detalle.estado = '0';
    var esta = <String>[];

    int rta;
    int rta2;
    for (final i in porConductorTmp) {
      for (final j in i.picks!) {
        if (detalle.uHBTCodAlistamient!.contains(j)) {
          esta.add(j);
        }
      }
    }

    if (!data) {
      rta = int.parse(detalle.cantdev!) - 1;
      rta2 = int.parse(detalle.falta!) + 1;
      detalle.cantdev = '$rta';
      detalle.falta = '$rta2';
    } else {
      rta = int.parse(detalle.cantdev!) + 1;
      rta2 = int.parse(detalle.falta!) - 1;
      detalle.cantdev = '$rta';
      detalle.falta = '$rta2';
    }

    for (final i in detalle.ids!) {
      elConductor.comentarios!.removeWhere((e) => e.id == '$i');
    }

    for (var i = 0; i < detalle.ids!.length; i++) {
      final factu = detalle.docNum!.split(',')[i].replaceAll(' ', '');
      final laDev = int.parse(detalle.devs![i]);
      final laId = '${detalle.ids![i]}';
      if (laDev - rta2 <= 0 && rta2 > 0) {
        for (var i = 0; i < laDev; i++) {
          elConductor.comentarios!.add(
            ComentarioDevuelto(
              puesto: i+1,
              id: laId,
              comentario: '',
              itemCode: detalle.itemCode,
              factura: factu
            )
          );
        }
        rta2 -= laDev;
        if (rta2 == 0) {
          break;
        }
      } else {
        if (rta2 > 0) {
          for (var i = 0; i < rta2; i++) {
            elConductor.comentarios!.add(
              ComentarioDevuelto(
                puesto: i+1,
                id: laId,
                comentario: '',
                itemCode: detalle.itemCode,
                factura: factu
              )
            );
          }
        }
        break;
      }

    }
    notifyListeners();
  }

  void detallesReset() {
    for (final i in detallesOnDBTmp) {
      i.cantdev = i.limit;
      i.falta = '0';
      i.estado = '0';
    }
    notifyListeners();
  }

  void pedirCausa(bool data) {
    queCausa = data;
    listaFaltantes = [];
    if (data) {
      for (final i in elConductor.detalles!) {
        if(i.falta != '0'){
          // print(i.id);
          listaFaltantes.add([
            '${i.id}',
            i.itemCode!,
            i.description!,
            '_'
          ]);
        }
      }
    }
    notifyListeners();
  }

  void sayWhy(String id, String data) {
    final item = listaFaltantes.firstWhere((e) => e[0] == id);
    item[3] = item[3] == data ? '_' : data;
    notifyListeners();
  }

  void versionFromWeb(String ver) {
    serverVersion = ver;
    boxUser.put('appVersion', ver);
    notifyListeners();
  }

  ///TOTALIZA DETALLE ACTUAL
  int totalDetsActual(String data) {
    var total = 0.0;
    for (final i in lasListas) {
      if (i.docEntry == data){
        for (final deta in i.detalle!) {
          total += double.parse(deta.priceAfVat!)*int.parse(deta.quantity!);
        }
      }
    }
    return int.parse('${total.round()}');
  }

  ///TOTALIZA DETALLE ACTUAL
  int totalIvaDetalle(String data) {
    var total = 0.0;
    for (final i in lasListas) {
      if (i.docEntry == data){
        for (final deta in i.detalle!) {
          final valorSin = double.parse(deta.price!)*int.parse(deta.quantity!);
          final valorCon = double.parse(deta.priceAfVat!)*int.parse(deta.quantity!);
          total += valorCon-valorSin;
        }
      }
    }
    return int.parse('${total.round()}');
  }

  ///PONE EN CEROS TODOS LOS PRODUCTOS DE UNA FACTURA
  void clearDetalles(String data) {

    if (lasListas.isNotEmpty) {
      for (final pick in lasListas) {
        if (pick.docEntry == data) {
          for (final i in pick.detalle!) {
            i.quantity = '0';
          }
          break;
        }
      }
    }
    notifyListeners();
  }


  ///MODIFICA CARGANDO
  void cambiar(bool data) {
    cargando = data;
    notifyListeners();
  }

  ///MODIFICA CARGANDO
  void cambiaReenvia(bool data) {
    reenviando = data;
    notifyListeners();
  }

  Future guardaInfoUser(ApiUser info) async {
    infoUsuario = info;
    await boxUser.put('token'                , info.token!);
    await boxUser.put('id'                   , info.user!.id.toString());
    await boxUser.put('name'                 , info.user!.name??'');
    await boxUser.put('email'                , info.user!.email??'');
    await boxUser.put('emailVerifiedAt'      , info.user!.emailVerifiedAt??'');
    await boxUser.put('twoFactorConfirmedAt' , info.user!.twoFactorConfirmedAt??'');
    await boxUser.put('currentTeamId'        , info.user!.currentTeamId??'');
    await boxUser.put('profilePhotoPath'     , info.user!.profilePhotoPath??'');
    await boxUser.put('cedula'               , info.user!.cedula??'');
    await boxUser.put('placa'                , info.user!.placa??'');
    await boxUser.put('rol'                  , info.user!.rol??'');
    await boxUser.put('estado'               , info.user!.estado??'');
    await boxUser.put('createdAt'            , info.user!.createdAt??'');
    await boxUser.put('updatedAt'            , info.user!.updatedAt??'');
    await boxUser.put('profilePhotoUrl'      , info.user!.profilePhotoUrl??'_');
    await boxUser.put('sede'                 , info.user!.sede??'BUC');
    notifyListeners();
  }

  Future addInitInfo(Bancos info) async {
    var bancos        = '';
    var comenta       = '';
    var codsEfectivo  = '';
    listaBancos       = [];
    listaComenta      = [];
    listaCodsEfectivo = [];

    for (final i in info.listaBancos!) {
      final banco = '${i.codBanco}:::${i.banco}';
      bancos = bancos == '' ? banco : '$bancos|||$banco';
      listaBancos.add(i);
    }

    for (final i in info.comenta!) {
      final comentario = '${i.codComentario}:::${i.comentario}';
      comenta = comenta == '' ? comentario : '$comenta|||$comentario';
      listaComenta.add(i);
    }

    for (final i in info.codsEfectivo!) {
      final efectivo = '${i.cuenta}:::${i.cede}';
      codsEfectivo = codsEfectivo == '' ? efectivo : '$codsEfectivo|||$efectivo';
      listaCodsEfectivo.add(i);
    }

    calidadImgs      = info.calidadImgs!;
    hayReen          = info.hayReenvios!;
    reenvSoloBase    = info.reenvSoloBase!;
    urlBase          = info.url!;
    urlCash          = info.urlEfectivo!;
    topeCash         = info.topeEfectivo!;
    apiVersion       = info.apiVersion!;
    urlApi           = '$urlBase$apiVersion';
    serverVersion    = info.version!;
    iOSserverVersion = info.iOSversion!;
    upgradeAndroid   = info.upgradeAndroid!;
    upgradeIos       = info.upgradeIos!;
    dirFormulario    = info.dirFormulario!;

    await boxUser.put('urlBase'        , urlBase);
    await boxUser.put('calidadImgs'    , '$calidadImgs');
    await boxUser.put('urlCash'        , urlCash);
    await boxUser.put('hayReen'        , '$hayReen');
    await boxUser.put('reenvSoloBase'  , '$reenvSoloBase');
    await boxUser.put('topeCash'       , '$topeCash');
    await boxUser.put('urlApi'         , urlApi);
    await boxUser.put('apiVersion'     , apiVersion);
    await boxUser.put('upgradeAndroid' , upgradeAndroid);
    await boxUser.put('upgradeIos'     , upgradeIos);
    await boxUser.put('bancos'         , bancos);
    await boxUser.put('comenta'        , comenta);
    await boxUser.put('dirFormulario'  , dirFormulario);
    await boxUser.put('appVersion'     , serverVersion);
    await boxUser.put('iOSappVersion'  , iOSserverVersion);
    await boxUser.put('codsEfectivo'   , codsEfectivo);

    notifyListeners();
  }

  void fueEnviado(String asunto, String que) {
    if (asunto == 'picks') {
      yaEnviado.picks!.add(que);
    }
    if (asunto == 'detas') {
      yaEnviado.detas!.add(que);
    }
    if (asunto == 'state') {
      yaEnviado.state!.add(que);
    }
    notifyListeners();
    guardaEnviados();
  }

  void limpiaEnviados() async {
    yaEnviado = YaEnviado(
      picks: [],
      detas: [],
      state: []
    );
    notifyListeners();
  }

  void guardaEnviados() {
    String ? guardaPicks;
    String ? guardaDetas;
    String ? guardaState;

    for (var pick in yaEnviado.picks!) {
      guardaPicks = guardaPicks == null ? pick : '$guardaPicks,$pick';
    }
    for (var deta in yaEnviado.detas!) {
      guardaDetas = guardaDetas == null ? deta : '$guardaDetas,$deta';
    }
    for (var state in yaEnviado.state!) {
      guardaState = guardaState == null ? state : '$guardaState,$state';
    }
  }

  void listasPorConductor(){
    detallesOnDBTmp = [];
    porConductor    = [];
    for (final pick in pickingsOnDB) {
      if (!porConductor.any((e) => e.placa == pick.uHBTPLaca)) {
        porConductor.add(PorTransportador(
          placa: pick.uHBTPLaca,
          nombre: pick.conductor,
          picks: [pick.uHBTCodAlistamient!],
          detalles: [],
          devus: [],
          comentarios: []
        ));
      } else {
        for (final el in porConductor) {
          if (el.placa == pick.uHBTPLaca) {
            el.picks!.add(pick.uHBTCodAlistamient!);
            break;
          }
        }
      }
    }
    for (final condu in porConductor) {
      for (final deta in detallesOnDB) {
        if (condu.picks!.contains(deta.uHBTCodAlistamient)) {
          condu.detalles!.add(deta);
        }
      }
    }

    porConductorTmp = porConductor;
    notifyListeners();
  }

  void muestraCombos (String data) {
    if (combosFact.contains(data)) {
      combosFact.remove(data);
    } else {
      combosFact.add(data);
    }
    notifyListeners();
  }

  void listaFactusNueva (PorTransportador condu) {
    elConductor = condu;
    estasFaturas = [];
    for (final deta in condu.detalles!) {
      if (estasFaturas.any((e) => e.docNum == deta.docNum)) {
        for (final laFactu in estasFaturas) {
          if (laFactu.docNum == deta.docNum) {
            laFactu.data!.add(deta);
          }
          break;
        }
      } else {
        estasFaturas.add(LogisticaFacturas(
          docNum: deta.docNum,
          data: [deta]
        ));
      }
    }
    notifyListeners();
  }

  void listaNueva (PorTransportador condu) {
    elConductor = condu;
    estosDetalles = [];
    for (final deta in condu.detalles!) {
      if (estosDetalles.any((e) => e.itemCode == deta.itemCode)) {
        final elDeta = estosDetalles.firstWhere((e) => e.itemCode == deta.itemCode);
        var laCant = 0;
        elDeta.ids!.add(deta.id!);
        elDeta.devs!.add(deta.cantdev!);
        for (final cant in elDeta.devs!) {
          final nuCant = int.parse(cant);
          laCant += nuCant;
        }
        elDeta.cantdev = '$laCant';
        elDeta.limit   = '$laCant';
        elDeta.docNum  = '${elDeta.docNum}, ${deta.docNum}';
        elDeta.uHBTCodAlistamient = elDeta.uHBTCodAlistamient!.contains(deta.uHBTCodAlistamient!) ? elDeta.uHBTCodAlistamient : '${elDeta.uHBTCodAlistamient}, ${deta.uHBTCodAlistamient}';
      } else {
        estosDetalles.add(DataDetalle(
          docEntry           : deta.docEntry,
          docNum             : deta.docNum,
          itemCode           : deta.itemCode,
          falta              : deta.falta,
          limit              : deta.limit,
          quantity           : deta.quantity,
          cantdev            : deta.cantdev,
          total              : deta.total,
          uHBTCodAlistamient : deta.uHBTCodAlistamient,
          description        : deta.description,
          createdAt          : deta.createdAt,
          updatedAt          : deta.updatedAt,
          estado             : deta.estado,
          estadoIni          : deta.estadoIni,
          muestra            : deta.muestra,
          deta               : deta.deta,
          detas              : deta.detas,
          razon              : deta.razon,
          verLista           : deta.verLista,
          ids                : [deta.id!],
          devs               : [deta.cantdev!],
        ));
      }
    }
    notifyListeners();
  }

  void deleteConductor() {
    porConductor.remove(elConductor);
    notifyListeners();
  }

  void muestroCombo(Detalle data) {
    data.muestra = data.muestra! ? false : true;
    notifyListeners();
  }

  void muestroComboLogistica(DataDetalle data) {
    data.muestra = data.muestra! ? false : true;
    notifyListeners();
  }

  void cambiaOpt(Comprobante data) {
    editandoVouch = Comprobante(
      valorAnterior : data.valor,
      original      : data.numero,
      picking       : data.picking,
      banco         : data.banco,
      numero        : data.numero,
      valor         : data.valor,
      fecha         : data.fecha,
      observaciones : data.observaciones,
      imagen        : data.imagen,
    );
    notifyListeners();
  }

  void actualizaVouchPendi(Comprobante data) {
    var dato           = listaVouPendientes.firstWhere((e) => e.numero == data.original);
    dato.banco         = data.banco;
    dato.numero        = data.numero;
    dato.valor         = data.valor;
    dato.observaciones = data.observaciones;
    dato.fecha         = data.fecha;
    notifyListeners();
  }

  String elSubtotal (String entry) {
    var total = 0;

    for (final data in lasListas) {
      if (data.docEntry == entry) {
        if (data.detalle!.any((e) => e.quantity != e.limit)) {
          for (final d in data.detalle!) {
            total += int.parse(d.subTotal!);
          }
        } else {
          total = int.parse(data.docTotal!);
        }
        break;
      }
    }
    return '$total';
  }

  void cancelaCometarios(bool data) {
    haceCancela = data;
    notifyListeners();
  }

  void agregaReenvia(bool agrega) {
    if (agrega) {
      listaComenta.add(Comenta(
        codComentario: '9000',
        comentario: 'REENVÍO'
      ));
    } else {
      listaComenta.removeWhere((e) => e.codComentario == '9000');
    }
    notifyListeners();
    listaComentarios('');
  }

  void activoReenv(bool data) {
    estoyReenv = data;
    notifyListeners();
  }

  Future quitarFactura(bool quitar, String docEntry) async  {
    Future.delayed(const Duration(seconds: 1));
    if (quitar) {
      var esta = Data();
      for (final i in lasListas) {
        if (i.docEntry == docEntry) {
          esta = i;
          break;
        }
      }
      lasListasReenv.add(esta);
      lasListas.remove(esta);
    } else {
      final ree = lasListasReenv.firstWhere((e) => e.docEntry == docEntry);
      lasListasReenv.remove(ree);
      ree.checked = false;
      for (final i in ree.detalle!) {
        i.quantity = i.limit;
        i.subTotal = i.gTotal;
      }
      lasListas.add(ree);
      if (!lasListasReenv.any((e) => e.uHBTCodAlistamient == ree.uHBTCodAlistamient)) {
        muestraReenv.remove(ree.uHBTCodAlistamient);
      }
    }
    notifyListeners();
    registrarEnHive();
    granTotal();
    crearListaPicks(pickActu);
  }

  int totalReen(String entry) {
    var valor = 0.0;
    for (final i in lasListasReenv) {
      if (i.docEntry == entry) {
        for (final det in i.detalle!) {
          final cant       = int.parse(det.limit!);
          final price      = double.parse(det.price!);
          final descu      = 1 - (det.descu!);
          final elPrice    = cant * price * descu;
          valor += (1 + det.tax!) * elPrice;
        }
        break;
      }
    }
    return (valor).round();
  }

  void limpiaReenv() {
    lasListasReenv = [];
    muestraReenv   = [];
    notifyListeners();
  }

  void queReenv(String pick) {
    if (muestraReenv.contains(pick)) {
      muestraReenv.remove(pick);
    } else {
      muestraReenv.add(pick);
    }
    notifyListeners();
  }

  String valorDescuPro(Detalle data) {
    var valor = 0.0;
    for (final factu in lasListas) {
      if (factu.docEntry == data.docEntry) {
        final descuSerk = double.parse(factu.discPrcnt!) / 100;
        final pronto = factu.prontoPago! ? 0.02 : 0;
        for (final item in factu.detalle!) {
          if (item.itemCode == data.itemCode) {
            final cant = int.parse(item.quantity!);
            final price = double.parse(item.price!);
            final descu = 1 - (item.descu! / 100);
            final elDescu = cant * price * item.descu!;
            final elPrice = (cant * price * descu);
            final priceSerk = elPrice * descuSerk;
            final elPronto = priceSerk * pronto;
            valor += elDescu + priceSerk + elPronto;
            break;
          }
        }
        break;
      }
    }
    return '\$${valor.round()}'.formatDecimal();
  }

  String valorIvaPro(Detalle data) {
    var valor = 0.0;
    for (final factu in lasListas) {
      if (factu.docEntry == data.docEntry) {
        final descuSerk = 1 - (double.parse(factu.discPrcnt!) / 100);
        for (final item in factu.detalle!) {
          if (item.itemCode == data.itemCode) {
            final descu = 1 - (item.descu!);
            final cant = int.parse(item.quantity!);
            final price = double.parse(item.price!);
            final elPrice = (cant * price * descu) * descuSerk;
            final iva = descuSerk < 1 ? double.parse(item.vatPrcnt!) / 100 : item.tax!;
            valor += iva * elPrice;
            break;
          }
        }
      }
    }
    return '\$${valor.round()}'.formatDecimal();
  }

  String valorDevuelto(Detalle data) {
    var valor = 0.0;
    for (final esta in lasListas) {
      if (esta.docEntry == data.docEntry) {
        final descuSerk = 1 - (double.parse(esta.discPrcnt!) / 100);
        for (var deta in esta.detalle!) {
          if (deta.itemCode == data.itemCode) {
            final cant       = int.parse(deta.limit!) - int.parse(deta.quantity!);
            final price      = double.parse(deta.price!);
            final descu      = 1 - (deta.descu!);
            final elPrice    = (cant * price * descu) * descuSerk;
            final elIva      = descuSerk < 1 ? double.parse(deta.vatPrcnt!) / 100 : deta.tax!;
            final iva        = elPrice * elIva;
            valor += elPrice + iva;
            break;     
          }
        }
        break;
      }
    }
    return '${valor.round()}';
  }

  bool montoVou() => totalPendienteActu() >= int.parse(totalPriceFact());

  List<ComentarioDevuelto> queComents(String data) {
    var coments = <ComentarioDevuelto>[];
    for (final i in elConductor.comentarios!) {
      if (i.itemCode == data) {
        coments.add(i);
      }
    }
    return coments;
  }

  void razonAll(String data, String coment) {
    for (final i in elConductor.comentarios!) {
      if (i.itemCode == data) {
        i.comentario = coment;
      }
    }
    notifyListeners();
  }

  void razonOne(String data, int puesto, String id, String coment) {
    elConductor.comentarios!.firstWhere((e) => e.puesto == puesto && e.id == id).comentario = coment;
    notifyListeners();
  }

  void muestraLista() {
    final deta = estosDetalles.firstWhere((e) => e.detas!);
    deta.verLista = deta.verLista! ? false : true;
    notifyListeners();
  }

  void reLog(bool data) {
    muestraRelog = data;
    notifyListeners();
  }

  void muestraClaveRelog (bool data) {
    claveRelog = data;
    notifyListeners();
  }

  bool esBase(String data) {
    var esBase = false;
    for (final i in lasListas) {
      if (i.uHBTCodAlistamient == data) {
        esBase = i.esBase!;
        break;
      }
    }
    return esBase;
  }

  void esteDocEntry(String entry) {
    esteEntry = entry;
    notifyListeners();
  }

  void otrasFacturas(String docu, String factu) {
    var facts = <String>[];
    otrasFactus = [];
    for (final i in lasListas) {
      if (i.docNum! != factu && i.cardCode == docu && !facts.contains(i.docNum)) {
        facts.add(i.docNum!);
      }
    }
    otrasFactus = facts;
    notifyListeners();
  }

  bool hayCredito(String data) => lasListas.where(
    (e) => e.uHBTCodAlistamient == data
  ).any(
    (e) => e.extraDays != '0' || e.extraMonth != '0'
  );

  void esCredito(String docEntry, bool ? data) {
    if (data != null) {
      for (final i in lasListas) {
        if (i.docEntry == docEntry) {
          i.credito = data;
          break;
        }
      }
    }
    notifyListeners();
    registrarEnHive();
  }

  void otraFacturaSinPagar() {
    for (final i in otrasFactus) {
      if (lasListas.isNotEmpty) {
        for (final pick in lasListas) {
          if (pick.docNum == i) {
            if (pick.checked!) {
              queFactura('${pick.docEntry}|$i');
              crearListaDetalles(pick.docEntry!);
              otrasFacturas(pick.cardCode!, i);
              break;
            }
          }
          break;
        }
      }
    }
    notifyListeners();
  }

  void limpiarComentarios() {
    if (lasListas.isNotEmpty) {
      for (final i in lasListas) {
        if (i.docEntry == factActu.split('|')[0]) {
          i.comentario = '';
          break;
        }
      }
    }
    notifyListeners();
  }

  void solicitaSiCredito(bool data) {
    preguntaCredito = data;
    notifyListeners();
    cambiar(false);
  }

  bool soyIOS(BuildContext context) => Theme.of(context).platform == TargetPlatform.iOS;

  bool esMenor(String local, String server, bool esIos) {
    var delServer = '';
    var rta = false;
    void continua() {
      final splitLocal  = local.split('.');
      final splitServer = delServer.split('.');
      for (var i = 0 ; i < splitLocal.length ; i++) {
        final estaVer = splitServer.length < splitLocal.length ? 0 : int.parse(splitServer[i]);
        if (int.parse(splitLocal[i]) < estaVer) {
          rta = true;
        }
      }
    }

    if ([null, ''].contains(server)) {
      solicitarBancos().then((v) {
        delServer = v.iOSversion!;
        continua();
      });
    } else {
      delServer = server;
      continua();
    }
    return rta;
  }

  void revisaPronto(String cardCode) {
    
    var mismoId = <Data>[];
    late Data unaFactu;

    for (final i in lasListas) {
      if (i.esBase! && i.cardCode == cardCode && i.docEntry != esteEntry && !i.credito! && i.checked!) {
        mismoId.add(i);
      }
    }

    var miValor = 0.0;
    
    for (final i in lasListas) {
      if (i.docEntry == esteEntry) {
        if (i.esBase!) {
          unaFactu = i;
          final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
          for (final deta in i.detalle!) {
            final cant  = int.parse(deta.quantity!);
            final price = double.parse(deta.price!);
            final descu = 1 - (deta.descu!);
            miValor += (cant * price * descu) * descuSerk;
          }          
        }
        break;
      }
    }
    
    void lasDemas() {
      var unValor = 0.0;

      for (final i in mismoId) {
        final descuSerk = 1 - (double.parse(i.discPrcnt!) / 100);
        for (final deta in i.detalle!) {
          final precio = double.parse(deta.price!);
          final cant = int.parse(deta.quantity!);
          final descu = 1 - (deta.descu!);
          unValor += (precio * cant * descu) * descuSerk;
        }
      }
      if (unValor + miValor >= 300000) {
        esProntoPago(esteEntry, true);
        for (final i in mismoId) {
          esProntoPago(i.docEntry!, true);
        }
      }else {
        if (unaFactu.groupNum == '11') {
          esProntoPago(esteEntry, false);
        }
        for (final i in mismoId) {
          if (i.groupNum == '11') {
            esProntoPago(i.docEntry!, false);
          }
        }  
      }
    }
    lasDemas();
    notifyListeners();
  }



  Future procesoCobrar(bool yaPregunto, BuildContext context) async {
    Future.delayed(const Duration(milliseconds: 500));
    
    var seguirPreguntando = true;
    
    Future comentar(List<Detalle> estas) async {
      for (var i = 0 ; i < estas.length ; i++) {

        void razonTodas() {
          seguirPreguntando = false;
          for (final todas in estas) {
            esteProducto(todas);
            guardaComentario();
          }
          cambiar(false);
          cambiaConTodas(false);
          agregaReenvia(false);
          cobrarPick();
          Navigator.of(context).pop();
        }

        Future pidoRazon() async {

          esteProducto(estas[i]);
          listaComentarios('');

          await responderFaltante(context).then((v) {
            if (conTodas) {
              seguirPreguntando = false;
              razonTodas();
            } else if (haceCancela) {
              seguirPreguntando = false;
              cancelaCometarios(false);
              cambiar(false);
            } else {
              guardaComentario();
            }
            editaComenta('');
          });

          if (i+1 == estas.length && seguirPreguntando) {
            cambiar(false);
            cobrarPick();
            if (estoyReenv) {
              activoReenv(false);
            } else {
              Timer(const Duration(milliseconds: 300),() => Navigator.of(context).pop());
            }
          }
        }

        if (seguirPreguntando) {
          if (i == 0 ) {
            await pidoRazon();
          } else {
            if (![null, ''].contains(estas[i-1].comentarioRuta)) {
              await pidoRazon();
            }
          }
          continue;
        } else {
          break;
        }
      }
    }

    if (yaPregunto) {
      if (lasListas.isNotEmpty) {
        for (final i in lasListas) {
          if (i.docEntry == esteEntry) {
            final tiene   = i.detalle!.any((e)   => e.quantity != e.limit);
            final estas   = i.detalle!.where((e) => e.quantity != e.limit).toList();
            final estasNo = i.detalle!.where((e) => e.quantity == e.limit).toList();
            
            if (tiene) {
              await comentar(estas).whenComplete((){
                for (final descoment in estasNo) {
                  descoment.comentarioRuta = '';
                }
                if (i.esBase! && !i.credito!) {
                  revisaPronto(i.cardCode!);
                }
              });
            } else {
              cobrarPick();
              for (final limpia in i.detalle!) {
                limpia.comentarioRuta = '';
              }
              if (i.esBase! && i.groupNum == '11') {
                revisaPronto(estaFactura().cardCode!);
              }

              if (estoyReenv) {
                activoReenv(false);
              } else {
                Navigator.of(context).pop();
              }              
              cambiar(false);
            }
            break;
          }
        }
      }
    } else {
      solicitaSiCredito(true);
    }
    notifyListeners();
  }
}