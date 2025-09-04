class FacturasCompletas {
  String ? status;
  String ? message;
  List<DatoFactura> ? data;

  FacturasCompletas({this.status, this.message, this.data});

  FacturasCompletas.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DatoFactura>[];
      json['data'].forEach((v) {
        data!.add(DatoFactura.fromJson(v));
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

class DatoFactura {
  int    ? id;
  int    ? idUser;
  int    ? cantdev;
  int    ? quantity;
  int    ? total;
  String ? uHBTCodAlistamient;
  String ? docEntry;
  String ? docNum;
  String ? comments;
  String ? valorInicialfact;
  String ? valorDevueltofact;
  String ? totalPricefact;
  String ? createdAt;
  String ? updatedAt;

  DatoFactura({
    this.id,
    this.idUser,
    this.cantdev,
    this.quantity,
    this.total,
    this.uHBTCodAlistamient,
    this.docEntry,
    this.docNum,
    this.comments,
    this.valorInicialfact,
    this.valorDevueltofact,
    this.totalPricefact,
    this.createdAt,
    this.updatedAt,
  });

  DatoFactura.fromJson(Map<String, dynamic> json) {
    id                 = json['id'];
    uHBTCodAlistamient = json['U_HBT_CodAlistamient'];
    docEntry           = json['DocEntry'];
    docNum             = json['DocNum'];
    comments           = json['Comments'];
    valorInicialfact   = json['ValorInicialfact'];
    valorDevueltofact  = json['ValorDevueltofact'];
    totalPricefact     = json['TotalPricefact'];
    createdAt          = json['created_at'];
    updatedAt          = json['updated_at'];
    idUser             = json['id_user'];
    cantdev            = 0;
    quantity           = 0;
    total              = 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id']                   = id;
    data['U_HBT_CodAlistamient'] = uHBTCodAlistamient;
    data['DocEntry']             = docEntry;
    data['DocNum']               = docNum;
    data['Comments']             = comments;
    data['ValorInicialfact']     = valorInicialfact;
    data['ValorDevueltofact']    = valorDevueltofact;
    data['TotalPricefact']       = totalPricefact;
    data['created_at']           = createdAt;
    data['updated_at']           = updatedAt;
    data['id_user']              = idUser;
    return data;
  }
}