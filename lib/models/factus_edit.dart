class FactusEdit {
  String? status;
  String? message;
  List<Factus>? factus;

  FactusEdit({this.status, this.message, this.factus});

  FactusEdit.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['factus'] != null) {
      factus = <Factus>[];
      json['factus'].forEach((v) {
        factus!.add(Factus.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (factus != null) {
      data['factus'] = factus!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Factus {
  int?    id;
  String? uHBTCodAlistamient;
  String? docEntry;
  String? docNum;
  String? comments;
  String? valorInicialfact;
  String? valorDevueltofact;
  String? totalPricefact;
  String? createdAt;
  String? updatedAt;
  int?    idUser;
  String? discPrcnt;
  String? docType;
  String? docDate;
  String? cardCode;
  String? numAtCard;
  String? slpCode;
  String? series;
  String? shipToCode;
  String? project;
  String? cashAcct;
  String? descargado;
  String? descuentoTotal;
  String? decuentoProntoPago;
  String? creditoFactura;
  String? groupNum;
  int?    prontoPago;
  String? descuentoAntiguo;
  bool?   agregada;
  String? sistemaFactura;

  Factus({
    this.id,
    this.uHBTCodAlistamient,
    this.docEntry,
    this.docNum,
    this.comments,
    this.valorInicialfact,
    this.valorDevueltofact,
    this.totalPricefact,
    this.createdAt,
    this.updatedAt,
    this.idUser,
    this.discPrcnt,
    this.docType,
    this.docDate,
    this.cardCode,
    this.numAtCard,
    this.slpCode,
    this.series,
    this.shipToCode,
    this.project,
    this.cashAcct,
    this.descargado,
    this.descuentoTotal,
    this.decuentoProntoPago,
    this.creditoFactura,
    this.groupNum,
    this.prontoPago,
    this.descuentoAntiguo,
    this.agregada,
    this.sistemaFactura,
  });

  Factus.fromJson(Map<String, dynamic> json) {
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
    discPrcnt          = json['DiscPrcnt'];
    docType            = json['DocType'];
    docDate            = json['DocDate'];
    cardCode           = json['CardCode'];
    numAtCard          = json['NumAtCard'];
    slpCode            = json['SlpCode'];
    series             = json['Series'];
    shipToCode         = json['ShipToCode'];
    project            = json['Project'];
    cashAcct           = json['CashAcct'];
    descargado         = json['Descargado'];
    descuentoTotal     = json['DescuentoTotal'];
    decuentoProntoPago = json['decuentoProntoPago'];
    creditoFactura     = json['creditoFactura'];
    groupNum           = json['groupNum'];
    prontoPago         = json['prontoPago'];
    descuentoAntiguo   = json['descuentoAntiguo'];
    sistemaFactura   = json['sistemaFactura'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id']                      = id;
    data['U_HBT_CodAlistamient']    = uHBTCodAlistamient;
    data['DocEntry']                = docEntry;
    data['DocNum']                  = docNum;
    data['Comments']                = comments;
    data['ValorInicialfact']        = valorInicialfact;
    data['ValorDevueltofact']       = valorDevueltofact;
    data['TotalPricefact']          = totalPricefact;
    data['created_at']              = createdAt;
    data['updated_at']              = updatedAt;
    data['id_user']                 = idUser;
    data['DiscPrcnt']               = discPrcnt;
    data['DocType']                 = docType;
    data['DocDate']                 = docDate;
    data['CardCode']                = cardCode;
    data['NumAtCard']               = numAtCard;
    data['SlpCode']                 = slpCode;
    data['Series']                  = series;
    data['ShipToCode']              = shipToCode;
    data['Project']                 = project;
    data['CashAcct']                = cashAcct;
    data['Descargado']              = descargado;
    data['DescuentoTotal']          = descuentoTotal;
    data['decuentoProntoPago']      = decuentoProntoPago;
    data['creditoFactura']          = creditoFactura;
    data['groupNum']                = groupNum;
    data['prontoPago']              = prontoPago;
    data['descuentoAntiguo']        = descuentoAntiguo;
    data['sistemaFactura']          = sistemaFactura;
    return data;
  }
}
