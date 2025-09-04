class PickingsEntregados {
  String     ? status;
  String     ? message = 'nada';
  List<Datos> ? data = [];

  PickingsEntregados({this.status, this.message, this.data});

  PickingsEntregados.fromJson(Map<String, dynamic> json) {
    status  = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Datos>[];
      json['data'].forEach((v) {
        data!.add(Datos.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status']  = status;
    data['message'] = message;
    if (this.data  != null) {
      data['data']  = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Datos {
  int? id;
  String ? uHBTCodAlistamient;
  String ? uHBTPLaca;
  String ? sede;
  String ? conductor;
  String ? cantFacturas;
  String ? valorInicial;
  String ? valorDevuelto;
  String ? totalPrice;
  String ? estado;
  String ? createdAt;
  String ? updatedAt;
  String ? sistema;
  String ? totalDescuentos;
  String ? totalCredito;
  String ? fileNcCabecera;
  String ? fileNcDetalle;

  Datos({
    this.id,
    this.uHBTCodAlistamient,
    this.uHBTPLaca,
    this.sede,
    this.conductor,
    this.cantFacturas,
    this.valorInicial,
    this.valorDevuelto,
    this.totalPrice,
    this.estado,
    this.createdAt,
    this.updatedAt,
    this.sistema,
    this.totalDescuentos,
    this.totalCredito,
    this.fileNcCabecera,
    this.fileNcDetalle,
  });

  Datos.fromJson(Map<String, dynamic> json) {
    id                 = json['id'];
    uHBTCodAlistamient = json['U_HBT_CodAlistamient'];
    uHBTPLaca          = json['U_HBT_PLaca'];
    sede               = json['Sede'];
    conductor          = json['Conductor'];
    cantFacturas       = json['Cant_Facturas'];
    valorInicial       = json['Valor_Inicial'];
    valorDevuelto      = json['ValorDevuelto'];
    totalPrice         = json['TotalPrice'];
    estado             = json['Estado'];
    createdAt          = json['created_at'];
    updatedAt          = json['updated_at'];
    sistema            = json['sistema'];
    totalDescuentos    = json['totalDescuentos'];
    totalCredito       = json['totalCredito'];
    fileNcCabecera     = json['fileNcCabecera'];
    fileNcDetalle      = json['fileNcDetalle'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id']                   = id;
    data['U_HBT_CodAlistamient'] = uHBTCodAlistamient;
    data['U_HBT_PLaca']          = uHBTPLaca;
    data['Sede']                 = sede;
    data['Conductor']            = conductor;
    data['Cant_Facturas']        = cantFacturas;
    data['Valor_Inicial']        = valorInicial;
    data['ValorDevuelto']        = valorDevuelto;
    data['TotalPrice']           = totalPrice;
    data['Estado']               = estado;
    data['created_at']           = createdAt;
    data['updated_at']           = updatedAt;
    data['sistema']              = sistema;
    data['totalDescuentos']      = totalDescuentos;
    data['totalCredito']         = totalCredito;
    data['fileNcCabecera']       = fileNcCabecera;
    data['fileNcDetalle']        = fileNcDetalle;
    return data;
  }
}