import 'dart:async';
import 'dart:convert';

import 'package:contados_logistica/functions/conectar_api.dart';
// import 'package:contados_logistica/models/voucher_model.dart';
import 'package:contados_logistica/pages/widgets/mostrar_alerta.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/int_format.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;


Future<String> syncEnvio() async {
  var mensaje = '';

  final url  = Uri.parse('${urlApi}guardarEnvio');



  List<Map<String,dynamic>> listaPicks = [];
  List<Map<String,dynamic>> listaComprobantes = [];

  for (final pickCode in PickingsProvider().dividirPicks()) {
    Map<String,dynamic> pick = {
      'U_HBT_CodAlistamient' : pickCode.first,
      'U_HBT_PLaca'          : '${infoUsuario.user!.placa}',
      'Cant_Facturas'        : '${lasListas.where((e) => e.uHBTCodAlistamient == pickCode.first).length}',
      'Valor_Inicial'        : '${PickingsProvider().totalPick(pickCode.first)}',
      'ValorDevuelto'        : '${PickingsProvider().totalDevsTotal(pickCode.first)}',
      'TotalCredito'         : '${PickingsProvider().totalCredis(pickCode.first)}',
      'TotalDescuentos'      : '${PickingsProvider().totalDescuActu(pickCode.first)}',
      'Sede'                 : '${infoUsuario.user!.sede}',
      'Conductor'            : '${infoUsuario.user!.name}',
      'TotalPrice'           : '${PickingsProvider().totalPrice(pickCode.first)}',
      'Sistema'              : PickingsProvider().esBase(pickCode.first) ? 'BASE' : 'TAT',
      'facturas'             : [],
      'facturas_reenviadas'  : []
    };

    List<Map<String,dynamic>> listaFacturas = [];

    for (final factu in lasListas.where((e) => e.uHBTCodAlistamient == pickCode.first)) {
      Map<String,dynamic> factura = {
        'DocNum'             : '${factu.docNum}',
        'DocEntry'           : '${factu.docEntry}',
        'ValorInicialfact'   : '${PickingsProvider().totalIniFactura(factu.docEntry!)}',
        'ValorDevueltofact'  : '${PickingsProvider().totalDetasPendconDescu(factu.docEntry!)}',
        'TotalPricefact'     : factu.credito! ? '0' : '${PickingsProvider().totalFacturaActualConIva(factu.docEntry!)}',
        'Comments'           : '${factu.comentario}',
        'DiscPrcnt'          : '${factu.discPrcnt}',
        'DocType'            : '${factu.docType}',
        'CardCode'           : '${factu.cardCode}',
        'CardName'           : '${factu.cardName}',
        'NumAtCard'          : '${factu.numAtCard}',
        'SlpCode'            : '${factu.slpCode}',
        'Series'             : '${factu.series}',
        'Project'            : '${factu.project}',
        'id_user'            : '${infoUsuario.user!.id}',
        'prontoPago'         : '${factu.prontoPago}',
        'decuentoProntoPago' : factu.credito! ? '0' : '${PickingsProvider().totalProntoFacturaActual(factu.docEntry!)}',
        'creditoFactura'     : !factu.credito! ? '0' : '${PickingsProvider().totalFacturaActualConIva(factu.docEntry!)}',
        'groupNum'           : '${factu.groupNum}',
        'sistemaFactura'     : '${factu.canalComercial}',
        'sistemaOrigen'      : '${factu.sistemaOrigen}',
        'productos'          : []
      };

      List<Map<String,dynamic>> listaProductos = [];

      for (final deta in factu.detalle!) {
        listaProductos.add(
          {
            'DocEntry'    : '${deta.docEntry}',
            'ItemCode'    : '${deta.itemCode}',
            'EAN'         : '${deta.ean}',
            'Quantity'    : '${deta.limit}',
            'Devuelto'    : '${int.parse(deta.limit!) - int.parse(deta.quantity!)}',
            'Total'       : '${deta.quantity}',
            'Description' : '${deta.dscription}',
            'Comments'    : '${deta.comentarioRuta}',
            'TaxCode'     : '${deta.taxCode}',
            'Price'       : '${deta.price}',
            'DiscPrcnt'   : '${deta.discPrcnt}',
            'WhsCode'     : '${deta.whsCode}',
            'SlpCode'     : '${deta.slpCode}',
            'OcrCode'     : '${deta.ocrCode}',
            'TaxOnly'     : deta.taxOnly ?? 'N',
            'vatPrcnt'    : deta.vatPrcnt!,
            'BaseLine'    : '${deta.baseLine}'
          }
        );
      }

      factura['productos'] = listaProductos;

      listaFacturas.add(factura);
    }

    pick['facturas'] = listaFacturas;

    List<Map<String,dynamic>> listaFacturasReenviadas = [];
    
    for (final reen in lasListasReenv.where((e) => e.uHBTCodAlistamient == pickCode.first)) {
      
      Map<String,dynamic> facturaReenviada = {
        'DocNum'            : '${reen.docNum}',
        'DocEntry'          : '${reen.docEntry}',
        'Comments'          : '',
        'ValorInicialfact'  : '${reen.docTotal}',
        'ValorDevueltofact' : '0',
        'TotalPricefact'    : '0',
        'DiscPrcnt'         : '${reen.discPrcnt}',
        'DocType'           : '${reen.docType}',
        'CardCode'          : '${reen.cardCode}',
        'NumAtCard'         : '${reen.numAtCard}',
        'SlpCode'           : '${reen.slpCode}',
        'Series'            : '${reen.series}',
        'Project'           : '${reen.project}',
        'id_user'           : '${infoUsuario.user!.id}',
        'creditoFactura'    : '0',
        'groupNum'          : '${reen.groupNum}',
        'sistemaFactura'    : '${reen.canalComercial}',
        'sistemaOrigen'     : '${reen.sistemaOrigen}',
        'productos'         : []
      };

      List<Map<String,String>> listaProductosReenviados = [];

      for (var detaR in reen.detalle!) {
        listaProductosReenviados.add({
          "DocEntry"    : '${detaR.docEntry}',
          "ItemCode"    : '${detaR.itemCode}',
          "Quantity"    : '${detaR.limit}',
          "Devuelto"    : '0',
          "Total"       : '0',
          "Description" : '${detaR.dscription}',
          "TaxCode"     : '${detaR.taxCode}',
          "Price"       : '${detaR.price}',
          "DiscPrcnt"   : '${detaR.discPrcnt}',
          "WhsCode"     : '${detaR.whsCode}',
          "SlpCode"     : '${detaR.slpCode}',
          "TaxOnly"     : detaR.taxOnly??'N',
          "OcrCode"     : '${detaR.ocrCode}',
          "VatPrcnt"    : detaR.vatPrcnt!,
          "BaseLine"    : '${detaR.baseLine}'
        });
      }

      facturaReenviada['productos'] = listaProductosReenviados;

      listaFacturasReenviadas.add(facturaReenviada);
    }

    pick['facturas_reenviadas'] = listaFacturasReenviadas;

    listaPicks.add(pick);
  }
  
  final dato = boxVouchers.get('vouchers')??[];

  for (final i in dato) {
    final comp = i.split(':::');
    listaComprobantes.add({
      'agencia'       : infoUsuario.user!.sede!,
      'banco'         : comp[0],
      'fecha'         : comp[1],
      'imagen'        : comp[2],
      'numero'        : comp[3],
      'observaciones' : comp[4],
      'valor'         : comp[6],
      'cuentaBanco'   : listaBancos.firstWhere((e) => e.banco == comp[0]).codBanco!,
    });
  }

  final envio = {'envio' : {
    'picks'        : listaPicks,
    'comprobantes' : listaComprobantes
  }};

  try {
    final response = await http.post(
      url,
      body: jsonEncode(envio),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      }
    );
    response.bodyBytes;
    final rta = json.decode(utf8.decode(response.bodyBytes));

    if (status.contains(response.statusCode)) {
      mensaje = rta['status'];
    } else {
      mensaje = rta['message'];
    }
  } catch (e) {
    mensaje = 'Error';
  }

  return mensaje;
}

Future<String> guardaImagen(String imagen, String picking, String numero , String siNo) async {
  var imageUrl = '';
  final url = Uri.parse('${urlApi}guardar-imagen');
  try {
    final response =  http.MultipartRequest('POST', url);

    final image = await http.MultipartFile.fromPath('imagen', imagen);
    final pick  = http.MultipartFile.fromString('picking', picking);
    final nume  = http.MultipartFile.fromString('numero', numero);
    final actu  = http.MultipartFile.fromString('actualizar', siNo);

    response.files.add(image);
    response.files.add(pick);
    response.files.add(nume);
    response.files.add(actu);

    await response.send().then((v) async {
      final data = await v.stream.transform(utf8.decoder).toList();

      for (final i in data) {
        final rta = json.decode(i);
        if (rta['status'] == 'success') {
          imageUrl = rta['url'];
        } else {
          imageUrl = rta['message'];
        }
      }

    });
  } catch (e) {
    imageUrl = e.toString();
  }

  return imageUrl;
}

Future<bool> tieneAlgo(String image) async {
  late bool esReal;
  final url = Uri.parse(image);
  try {
    await http.post(url).then((v) {
      if (status.contains(v.statusCode)) {
        esReal = true;
      } else {
        esReal = false;
      }
    });
  } catch (e) {
    esReal = false;
  }
  return esReal;
}


Future<String> syncVouchers() async {

  var mensaje = '';
  List<Map<String,String>> comprobantes = [];
  Map<String,dynamic> listVouchers;

  final data = boxVouchPend.get('valorPendiente')![0].split(':::');
  final dato = boxVouchPend.get('vouchers')!;

  for (final i in dato) {
    final comp = i.split(':::');
    comprobantes.add({
      'agencia'       : infoUsuario.user!.sede!,
      'banco'         : comp[0],
      'fecha'         : comp[1],
      'imagen'        : comp[2],
      'numero'        : comp[3],
      'observaciones' : comp[4],
      'picking'       : data[1],
      'valor'         : comp[6],
      'cuentaBanco'   : listaBancos.firstWhere((e) => e.banco == comp[0]).codBanco!,
    });
  }
  listVouchers = {
    'comprobante': comprobantes
  };
  
  final url = Uri.parse('${urlApi}guardarComprobante');
  try {
    final response = await http.post(
      url,
      body: jsonEncode(listVouchers),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      }
    );
    final rta = json.decode(utf8.decode(response.bodyBytes));
    if (status.contains(response.statusCode)) {
      mensaje = rta['status'];
    } else {
      mensaje = rta['message'];
    }
  } catch (e) {
    mensaje = 'conexión';
  }
  return mensaje;
}

Future<String> updateEstado(String data, String estado) async {
  var mensaje = '';
  final elBody = {
    'Picking':data,
    'Estado':estado
  };
  final url = Uri.parse('${urlApi}IniciarRuta');
  try {
    final response = await http.post(
      url,
      body: jsonEncode(elBody),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      }
    );
    final rta = json.decode(utf8.decode(response.bodyBytes));
    if (status.contains(response.statusCode)) {
      mensaje = rta['status'];
    } else {
      mensaje = 'Error';
    }
  } catch (e) {
    mensaje = 'Error';
  }
  return mensaje;
}

Future<String> existeComprobante (String cod, String valor, String fecha) async {
  final url = Uri.parse('${urlApi}ConsultarComprobante');
  var mensaje = '';
  final comprobante = {
    'numeroComprobante' : cod,
    'valor'             : valor,
    'fecha'             : fecha
  };
  try {
    final response = await http.post(
      url,
      body: jsonEncode(comprobante),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}"
      }
    );
    if (status.contains(response.statusCode)) {
      final rta = json.decode(utf8.decode(response.bodyBytes));
      mensaje = rta['status'];
    } else {
      mensaje = 'existe';
    }
  } catch (e) {
    mensaje = 'Error';
  }
  return mensaje;
}

Future<String> actualizaWhy() async {
  var mensaje = '';
  var razones = <Map<String,dynamic>>[];
  var item = <List<dynamic>>[];

  for (final i in estosDetalles) {
    for (final j in elConductor.comentarios!) {
      if (j.itemCode == i.itemCode) {
        void agrego() => item.add([j.id, [[1, j.comentario]]]);
        if (item.isEmpty) {
          agrego();
        } else {
          if (item.any((e) => e[0] == j.id)) {
            for (var este in item) {
              if (este[0] == j.id) {
                if (este[1].any((e) => e[1] == j.comentario)) {
                  for (final razon in este[1]) {
                    if (razon[1] == j.comentario) {
                      razon[0] += 1;
                    }
                  }
                } else {
                  este[1].add([1,j.comentario]);
                }
              }
            }
          } else {
            agrego();
          }
        }
      }
    }
  }

  for (final rta in item) {
    for (final detas in rta[1]) {
      void agrego() => razones.add({
        'id' : rta[0],
        'comentario_ruta' : '${detas[1] == 'DEV01' || detas[1] == 'DEV02' ? 0 : detas[0]} - ${detas[1]}'
      });
      if (razones.isEmpty) {
        agrego();
      } else {
        if (razones.any((e) => e['id'] == rta[0])) {
          for (final razon in razones) {
            if (razon['id'] == rta[0]) {
              razon['comentario_ruta'] = '${razon['comentario_ruta']}, ${detas[1] == 'DEV01' || detas[1] == 'DEV02' ? 0 : detas[0]} - ${detas[1]}';
            }
          }
        } else {
          agrego();
        }
      }
    }
  }

  final url = Uri.parse('${urlApi}Devueltosrutero');
  try {
    final response = await http.post(
      url,
      body: jsonEncode(razones),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}"
      }
    );

    if (status.contains(response.statusCode)) {
      final rta = json.decode(utf8.decode(response.bodyBytes));
      mensaje = rta['status'];
    } else {
      mensaje = 'Error';
    }
  } catch (e) {
    mensaje = 'Error';
  }
  return mensaje;
}

Future verificarTope(PickingsProvider hacer, BuildContext context) async {
  final url = Uri.parse('${urlApi}consultar-valor-efectivo?pick_id=${tempVoucher.picking}');
  void digo(String que) {
    Timer(const Duration(milliseconds: 300), (){
      if (context.mounted) {
        mostrarAlerta(que, context);
      }
      hacer.cambiar(false);
    });
  }
  try {
    await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${boxUser.get('token')!}",
        "Accept" : "application/json",
        "Content-Type"  : "application/json",
      }
    ).then((v){
      final data = json.decode(utf8.decode(v.bodyBytes));
      if (v.statusCode == 200) {
        if (data['status'] == 'success') {
          final int tope = data['tope'];
          if (tope > 100000 || tope < topeCash) {
            PickingsProvider().setTopeCash(tope);
            digo('Ahora el monto máximo es de \$${'$tope'.formatDecimal()}');
          } else {
            digo('El monto máximo no ha cambiado');
          }
        }
      } else {
        digo('${data['message']}'.contains('Unauthenticated') ? 'Sesisón expirada, actualice su sesión.' : data['message']);
      }
    });
  } catch (e) {
    digo('Error de conexión');
  }
}