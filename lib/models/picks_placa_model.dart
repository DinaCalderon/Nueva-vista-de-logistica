class PicksPlaca {
  String? status;
  String? message;
  List<LosData>? data;

  PicksPlaca({this.status, this.message, this.data});

  PicksPlaca.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <LosData>[];
      json['data'].forEach((v) {
        data!.add(LosData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status']  = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LosData {
  int? id;
  String? uHBTCodAlistamient;
  String? uHBTPLaca;
  String? sede;
  String? conductor;
  String? cantFacturas;
  String? valorInicial;
  String? valorDevuelto;
  String? totalPrice;
  String? estado;
  String? createdAt;
  String? updatedAt;
  String? sistema;
  String? numGrupo;
  String? mesesExtra;
  String? diasExtra;
  String? totalDescuentos;
  String? totalCredito;
  String? fileNcCabecera;
  String? fileNcDetalle;
  int? habilitarEdicion;
  int? estadoRevision;
  int? sistemaFactura;

  LosData({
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
    this.numGrupo,
    this.mesesExtra,
    this.diasExtra,
    this.totalDescuentos,
    this.totalCredito,
    this.fileNcCabecera,
    this.fileNcDetalle,
    this.habilitarEdicion,
    this.estadoRevision,
    this.sistemaFactura
  });

  LosData.fromJson(Map<String, dynamic> json) {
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
    numGrupo           = json['num_grupo'];
    mesesExtra         = json['meses_extra'];
    diasExtra          = json['dias_extra'];
    totalDescuentos    = json['TotalDescuentos'];
    totalCredito       = json['TotalCredito'];
    fileNcCabecera     = json['file_nc_cabecera'];
    fileNcDetalle      = json['file_nc_detalle'];
    habilitarEdicion   = json['habilitarEdicion'];
    estadoRevision     = json['EstadoRevision'];
    sistemaFactura     = json['sistemaFactura'];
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
    data['num_grupo']            = numGrupo;
    data['meses_extra']          = mesesExtra;
    data['dias_extra']           = diasExtra;
    data['TotalDescuentos']      = totalDescuentos;
    data['TotalCredito']         = totalCredito;
    data['file_nc_cabecera']     = fileNcCabecera;
    data['file_nc_detalle']      = fileNcDetalle;
    data['habilitarEdicion']     = habilitarEdicion;
    data['EstadoRevision']       = estadoRevision;
    data['sistemaFactura']       = sistemaFactura;
    return data;
  }
}