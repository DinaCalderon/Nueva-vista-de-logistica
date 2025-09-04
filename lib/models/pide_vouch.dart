class PideVouch {
  String      ? status;
  String      ? message;
  List<Comps> ? comps;

  PideVouch({this.status, this.message, this.comps});

  PideVouch.fromJson(Map<String, dynamic> json) {
    status  = json['status'];
    message = json['message'];
    if (json['comps'] != null) {
      comps = <Comps>[];
      json['comps'].forEach((v) {
        comps!.add(Comps.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status']  = status;
    data['message'] = message;
    if (comps != null) {
      data['comps'] = comps!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Comps {
  int? id;
  String? agencia;
  String? banco;
  String? numero;
  String? valor;
  String? soporte;
  String? observaciones;
  String? fecha;
  String? descargado;
  String? createdAt;
  String? updatedAt;
  int?    idPicks;
  String? codigoBanco;
  String? cuentaBanco;
  String? valorInicial;
  String? respaldoInicial;
  int? imagenErrada;

  Comps({
    this.id,
    this.agencia,
    this.banco,
    this.numero,
    this.valor,
    this.soporte,
    this.observaciones,
    this.fecha,
    this.descargado,
    this.createdAt,
    this.updatedAt,
    this.idPicks,
    this.codigoBanco,
    this.cuentaBanco,
    this.valorInicial,
    this.respaldoInicial,
    this.imagenErrada
  });

  Comps.fromJson(Map<String, dynamic> json) {
    id              = json['id'];
    agencia         = json['agencia'];
    banco           = json['banco'];
    numero          = json['numero'];
    valor           = json['valor'];
    soporte         = json['soporte'];
    observaciones   = json['observaciones'];
    fecha           = json['fecha'];
    descargado      = json['descargado'];
    createdAt       = json['created_at'];
    updatedAt       = json['updated_at'];
    idPicks         = json['id_picks'];
    codigoBanco     = json['codigoBanco'];
    cuentaBanco     = json['cuentaBanco'];
    valorInicial    = json['valorInicial'];
    respaldoInicial = json['respaldoInicial'];
    imagenErrada    = json['imagen_errada'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id']              = id;
    data['agencia']         = agencia;
    data['banco']           = banco;
    data['numero']          = numero;
    data['valor']           = valor;
    data['soporte']         = soporte;
    data['observaciones']   = observaciones;
    data['fecha']           = fecha;
    data['descargado']      = descargado;
    data['created_at']      = createdAt;
    data['updated_at']      = updatedAt;
    data['id_picks']        = idPicks;
    data['codigoBanco']     = codigoBanco;
    data['cuentaBanco']     = cuentaBanco;
    data['valorInicial']    = valorInicial;
    data['respaldoInicial'] = respaldoInicial;
    data['imagen_errada']   = imagenErrada;
    return data;
  }
}
