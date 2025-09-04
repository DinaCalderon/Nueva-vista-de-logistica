class PickEdit {
  String? status;
  String? message;
  List<LaData>? laData;

  PickEdit({this.status, this.message, this.laData});

  PickEdit.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['laData'] != null) {
      laData = <LaData>[];
      json['laData'].forEach((v) {
        laData!.add( LaData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (laData != null) {
      data['laData'] = laData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LaData {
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

  LaData({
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
  });

  LaData.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}