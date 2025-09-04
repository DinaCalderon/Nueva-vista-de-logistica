import 'dart:convert';
import 'package:contados_logistica/models/detas_edit.dart';
import 'package:contados_logistica/models/detas_reens_edit.dart';
import 'package:contados_logistica/models/factus_edit.dart';
import 'package:contados_logistica/models/picks_placa_model.dart';
import 'package:contados_logistica/models/pide_vouch.dart';
import 'package:contados_logistica/models/reens_edit.dart';
import 'package:contados_logistica/models/valor_nota_credito.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:contados_logistica/models/api_images_model.dart';

import 'package:contados_logistica/models/bancos_model.dart';
import 'package:contados_logistica/models/combos_model.dart';
import 'package:contados_logistica/models/detalles_model.dart';
import 'package:contados_logistica/models/facturas_model.dart';
import 'package:contados_logistica/models/lista_model.dart';
import 'package:contados_logistica/models/pickings_entregados_model.dart';
import 'package:contados_logistica/models/user_model.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';

DateTime ? elTiempo;

final headers = {
  "Content-Type": "application/json",
  "Accept": "application/json",
  "Authorization": "Bearer ${boxUser.get('token')}",
};

///||||||||||||||||||||| AQUÍ PIDO ACCESO CON USUARIO Y PASSWORD |||||||||||||||||||||
Future<ApiUser> loginApi(String elUser, String elPass, bool quien, BuildContext context) async {

  late ApiUser usu;

  final extra = quien ? 'loginLogistica' : 'login';
  final url  = Uri.parse('$urlApi$extra');

  final user = quien ? 'name' : 'placa';
  final pass = quien ? 'password' : 'cedula';
  final body = <String, String>{
    pass : elPass,
    user : elUser,
  };
  try {
    await http.post(
      url,
      body: jsonEncode(body),
      headers: {
        "accept"       : "application/json",
        "Content-Type" : "application/json"
      }
    ).then((v){
      if (status.contains(v.statusCode)) {
        final rta  = json.decode(utf8.decode(v.bodyBytes));
        final data = ApiUser.fromJson(rta);
        data.status = 'success';
        usu = data;
      } else {
        usu = ApiUser(message: 'Usuario y/o password errados');
      }
    });
  } catch (e) {
    usu = ApiUser(message: 'Falló la conexión');
  }
  return usu;
}


///||||||||||||||||||||| AQUÍ SE RECIBEN PICKINGS |||||||||||||||||||||

Future<PickData>solicitarLista(String pick, bool esBase) async {
  var rta = PickData();
  final url = Uri.parse('$urlApi${esBase ? 'CargarPickingBase' : 'CargarPicking'}');
  try {
    final response = await http.post(
      url,
      headers: {
        "Accept"       : "application/json",
        "Content-Type" : "application/json",
        "Authorization": "Bearer ${boxUser.get('token')}"
      },
      body: jsonEncode({esBase ? 'cargue' : 'picking' : pick})
    );
    final data = json.decode(utf8.decode(response.bodyBytes));

    rta = PickData.fromJson(data);

  } catch (e) {
    rta = PickData(status: 'error');
  }
  return rta;
}

Future<RtaCombo?>solicitarCombos(String pick, bool esBase) async {
  var rta = RtaCombo();
  final url = Uri.parse('${urlApi}CargarCombosBaseTat');
  Map<String, dynamic> dato = {};
  var combos = <String>[];
  for (final i in lasListas) {
    if (i.uHBTCodAlistamient == pick) {
      for (final j in i.detalle!) {
        if (j.dscription!.toUpperCase().startsWith('CBO')) {
          combos.add(j.itemCode!);
        }
      }
    }
  }
  dato = {
    'cods'    : combos,
    'sistema' : esBase ? 'BASE' : 'TAT'
  };
  try {
    final response = await http.post(
      url,
      body: jsonEncode(dato),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      },
    );

    final data = json.decode(utf8.decode(response.bodyBytes));
    rta = RtaCombo.fromJson(data);
    
  } catch (e) {
    rta.status = 'error';
  }
  return rta;
}

Future<PicksPlaca>solicitarPicks() async {
  var rta = PicksPlaca();
  final url = Uri.parse('${urlApi}pidePicksPlaca');
  Map<String, dynamic> dato = {};
  
  dato = {
    'placa' : infoUsuario.user!.placa!
  };
  
  try {
    await http.post(
      url,
      body: jsonEncode(dato),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      },
    ).then((v){
      if (status.contains(v.statusCode)) {
        final data = json.decode(utf8.decode(v.bodyBytes));
        rta = PicksPlaca.fromJson(data);        
      } else {
        rta.status = 'error';
      }
    });
  } catch (e) {
    rta.status = 'error';
  }
  return rta;
}

Future<FactusEdit>pideFactus(String pick) async {
  Future.delayed(const Duration(milliseconds: 200));
  var rta = FactusEdit();
  final url = Uri.parse('${urlApi}pideFactus');
  Map<String, dynamic> dato = {};
  
  dato = {
    'pick' : pick
  };
  
  try {
    await http.post(
      url,
      body: jsonEncode(dato),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      },
    ).then((v) {
      if (status.contains(v.statusCode)) {
        final data = json.decode(utf8.decode(v.bodyBytes));
        rta = FactusEdit.fromJson(data);        
      } else {
        rta.status = 'error';
      }
    });

  } catch (e) {
    rta.status = 'error';
  }
  return rta;
}

Future<DetasEdit>pideDetas(String pick) async {
  var rta = DetasEdit();
  final url = Uri.parse('${urlApi}pideDetas');
  Map<String, dynamic> dato = {};
  
  dato = {
    'pick' : pick
  };
  
  try {
    await http.post(
      url,
      body: jsonEncode(dato),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      },
    ).then((v) {
      if (status.contains(v.statusCode)) {
        final data = json.decode(utf8.decode(v.bodyBytes));
        rta = DetasEdit.fromJson(data);        
      } else {
        rta.status = 'error';
      }
    });

  } catch (e) {
    rta.status = 'error';
  }
  return rta;
}

Future<ReensEdit>pideReens(String pick) async {
  var rta = ReensEdit();
  final url = Uri.parse('${urlApi}pideReens');
  Map<String, dynamic> dato = {};
  
  dato = {
    'pick' : pick
  };
  
  try {
    await http.post(
      url,
      body: jsonEncode(dato),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      },
    ).then((v) {
      if (status.contains(v.statusCode)) {
        final data = json.decode(utf8.decode(v.bodyBytes));
        rta = ReensEdit.fromJson(data);        
      } else {
        rta.status = 'error';
      }
    });

  } catch (e) {
    rta.status = 'error';
  }
  return rta;
}

Future<DetasReensEdit>pideDetasReens(String pick) async {
  var rta = DetasReensEdit();
  final url = Uri.parse('${urlApi}pideDetasReens');
  Map<String, dynamic> dato = {};
  
  dato = {
    'pick' : pick
  };
  
  try {
    await http.post(
      url,
      body: jsonEncode(dato),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      },
    ).then((v) {
      if (status.contains(v.statusCode)) {
        final data = json.decode(utf8.decode(v.bodyBytes));
        rta = DetasReensEdit.fromJson(data);        
      } else {
        rta.status = 'error';
      }
    });

  } catch (e) {
    rta.status = 'error';
  }
  return rta;
}

Future<PideVouch>pideVouch(String pick) async {
  var rta = PideVouch();
  final url = Uri.parse('${urlApi}pideVouch');
  Map<String, dynamic> dato = {};
  
  dato = {
    'pick' : pick
  };
  
  try {
    await http.post(
      url,
      body: jsonEncode(dato),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}",
      },
    ).then((v) {
      if (status.contains(v.statusCode)) {
        final data = json.decode(utf8.decode(v.bodyBytes));
        rta = PideVouch.fromJson(data);
      } else {
        rta.status = 'error';
      }
    });

  } catch (e) {
    rta.status = 'error';
  }
  return rta;
}

Future<Bancos>solicitarBancos() async {
  var rta = Bancos();
  final url = Uri.parse('https://ser-k.app/appTransportadores/variablesContadosDpjd.json');

  try {
    final response = await http.get(url);
    if (status.contains(response.statusCode)) {
      final data = json.decode(utf8.decode(response.bodyBytes));
      rta = Bancos.fromJson(data);
    }
  } catch (e) {
    rta = Bancos(url: 'Nada');
  }
  return rta;
}

///||||||||||||||||||||| AQUÍ SE VERIFICA SI EL token AÚN EXISTE |||||||||||||||||||||
Future<bool> syncnApi(String token) async {
  bool message = false;

  final url = Uri.parse('${urlApi}users');

  try {
    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
      }
    );
    
    if (status.contains(response.statusCode)) {
      message = true;
    } 
  } catch (e) {
    message = false;
  }
  return message;
}

///||||||||||||||||||||| AQUÍ SE VERIFICA SI EL token AÚN EXISTE |||||||||||||||||||||
Future<List<DataDetalle>> solicitaDetalles() async {
  final token  = boxUser.get('token');
  var data = <DataDetalle>[];
  var docsEntry = '';

  for (final i in facturasOnDB) {
    if (docsEntry == '') {
      docsEntry = i.docEntry!;
    } else {
      docsEntry = '$docsEntry,${i.docEntry!}';
    }
  }

  final url = Uri.parse('${urlApi}devueltosdetalle2');

  try {
    final response = await http.post(
      url,
      body: {"docsEntry": docsEntry},
      headers: {
        "accept"       : "application/json",
        "Authorization": "Bearer $token",
      }
    );
    
    if (status.contains(response.statusCode)) {
      final rta  = json.decode(utf8.decode(response.bodyBytes));
      for (final i in rta['data']) {
        data.add(DataDetalle.fromJson(i));
      }
    } 
  } catch (e) {
    data = [DataDetalle(docEntry: 'ninguno')];
  }
  return data;
}

///||||||||||||||||||||| AQUÍ SE VERIFICA SI EL token AÚN EXISTE |||||||||||||||||||||
Future<List<DatoFactura>> solicitaFacturas() async {
  final token  = boxUser.get('token');
  var data = <DatoFactura>[];
  var listPicks = '';
  
  for (final i in pickingsOnDB) {
    if (listPicks == '') {
      listPicks = i.uHBTCodAlistamient!;
    } else {
      listPicks = '$listPicks,${i.uHBTCodAlistamient!}';
    }
  }
  // print(listPicks);
  final url = Uri.parse('${urlApi}devueltosfactura2');

  try {
    final response = await http.post(
      url,
      body: {"picks": listPicks},
      headers: {
        "accept"       : "application/json",
        "Authorization": "Bearer $token",
      }
    );
    
    if (status.contains(response.statusCode)) {
      // print(infoUsuario.token);
      final rta  = json.decode(utf8.decode(response.bodyBytes));
      
      for (final i in rta['data']) {
        data.add(DatoFactura.fromJson(i));
      }
    } else {
      data = [];
    }
  } catch (e) {
    data = [];
  }
  return data;
}

///||||||||||||||||||||| AQUÍ SE EJECUTA LOGOUT |||||||||||||||||||||
Future<PickingsEntregados> pickingsEntregados(String sede) async {
  var pick = PickingsEntregados();
  
  final url = Uri.parse('${urlApi}devueltosPicking2');
  final token = boxUser.get('token');

  try {
    final response = await http.post(
      url,
      headers: {
        "Accept"       : "application/json",
        // "Content-Type" : "application/json",
        "Authorization": "Bearer $token",
      },
      body: {"sede": sede}
    );
    final rta  = json.decode(utf8.decode(response.bodyBytes));
    if (status.contains(response.statusCode)) {
      pick = PickingsEntregados.fromJson(rta);
    }
  } catch (e) {
    pick = PickingsEntregados(
      status: 'error'
    );
  }
  return pick;
}

Future<ApiImages> pideVouchersPendientes() async {
  Future.delayed(const Duration(milliseconds: 300));
  final url = Uri.parse('${urlApi}validar-comprobantes-faltantes');
  ApiImages respuesta;
  final body = <String, String>{
    'placa' : boxUser.get('placa')!
  };
  try {
    final response = await http.post(
      url,
      body: jsonEncode(body),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}"
      }
    );
    final rta = json.decode(utf8.decode(response.bodyBytes));
    if (response.statusCode == 200) {
      respuesta = ApiImages.fromJson(rta);
      if (respuesta.status == 'error') {
        respuesta =  ApiImages(status: 'nada');        
      }
    } else {
      respuesta =  ApiImages(message: 'nada');
    }
  } catch (e) {
    respuesta = ApiImages(message: 'Error');
  }
  return respuesta;
}

Future<ValorNotaCredito> consultaNota() async {
  final url = Uri.parse('${urlApi}consultar-saldo-nota-credito');
  ValorNotaCredito respuesta;
  final body = <String, String>{
    'codigoCliente' : docuNota,
    'numeroNota' : tempVoucher.numero!,
    'montoFacturas' : '$valorDocu'
  };
  try {
    final response = await http.post(
      url,
      body: jsonEncode(body),
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}"
      }
    );
    final rta = json.decode(utf8.decode(response.bodyBytes));
    if (status.contains(response.statusCode)) {
      respuesta = ValorNotaCredito.fromJson(rta);
    } else {
      respuesta = ValorNotaCredito(
        status: 'Nada',
        message: 'No se puede asignar esta Nota Crédito',
        saldoNota: 0
      );
    }
  } catch (e) {
    respuesta = ValorNotaCredito(
      status: 'conexión',
      message: 'fallo de conexión',
      saldoNota: 0
    );
  }
  return respuesta;
}

Future<RtaCombo> solicitarCombosFull() async {
  final url = Uri.parse('${urlApi}CargarAllCombos');
  RtaCombo respuesta;
  try {
    final response = await http.post(
      url,
      headers: {
        "Content-Type"  : "application/json",
        "Accept"        : "application/json",
        "Authorization" : "Bearer ${boxUser.get('token')}"
      }
    );
    if (status.contains(response.statusCode)) {
      final rta = json.decode(utf8.decode(response.bodyBytes));
      respuesta = RtaCombo.fromJson(rta);
    } else {
      respuesta =  RtaCombo(status: 'Error');
    }
  } catch (e) {
    respuesta = RtaCombo(status: 'Error');
  }
  return respuesta;
}


///||||||||||||||||||||| AQUÍ SE EJECUTA LOGOUT |||||||||||||||||||||
Future<String> logoutApi() async {
  var mensaje = '';
  final url = Uri.parse('${urlApi}logout');
  final token = boxUser.get('token');
  try {
    final response = await http.post(
      url,
      headers: {
        "Accept"       : "application/json",
        "Content-Type" : "application/json",
        "Authorization": "Bearer $token",
      }
    );
    final rta  = json.decode(utf8.decode(response.bodyBytes));
    if (status.contains(response.statusCode)) {
      mensaje = rta['status'];
    }
  } catch (e) {
    mensaje = 'Error';
  }
  return mensaje;
}

///LISTA DE STATUS CODE DEL 200 AL 299
final status = [
  200,201,202,203,204,205,206,207,208,209,
  210,211,212,213,214,215,216,217,218,219,
  220,221,222,223,224,225,226,227,228,229,
  230,231,232,233,234,235,236,237,238,239,
  240,241,242,243,244,245,246,247,248,249,
  250,251,252,253,254,255,256,257,258,259,
  260,261,262,263,264,265,266,267,268,269,
  270,271,272,273,274,275,276,277,278,279,
  280,281,282,283,284,285,286,287,288,289,
  290,291,292,293,294,295,296,297,298,299
];