class ReensEdit {
  String? status;
  String? message;
  List<Reens>? reens;

  ReensEdit({this.status, this.message, this.reens});

  ReensEdit.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['reens'] != null) {
      reens = <Reens>[];
      json['reens'].forEach((v) {
        reens!.add(Reens.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (reens != null) {
      data['reens'] = reens!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Reens {
  int?    id;
  String? createdAt;
  String? updatedAt;
  String? uHBTCodAlistamient;
  String? docEntry;
  String? docNum;
  String? comments;
  String? valorInicialfact;
  String? valorDevueltofact;
  String? totalPricefact;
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
  bool?   agregada;

  Reens({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.uHBTCodAlistamient,
    this.docEntry,
    this.docNum,
    this.comments,
    this.valorInicialfact,
    this.valorDevueltofact,
    this.totalPricefact,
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
    this.agregada
  });

  Reens.fromJson(Map<String, dynamic> json) {
    id                 = json['id'];
    createdAt          = json['created_at'];
    updatedAt          = json['updated_at'];
    uHBTCodAlistamient = json['U_HBT_CodAlistamient'];
    docEntry           = json['DocEntry'];
    docNum             = json['DocNum'];
    comments           = json['Comments'];
    valorInicialfact   = json['ValorInicialfact'];
    valorDevueltofact  = json['ValorDevueltofact'];
    totalPricefact     = json['TotalPricefact'];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id']                   = id;
    data['created_at']           = createdAt;
    data['updated_at']           = updatedAt;
    data['U_HBT_CodAlistamient'] = uHBTCodAlistamient;
    data['DocEntry']             = docEntry;
    data['DocNum']               = docNum;
    data['Comments']             = comments;
    data['ValorInicialfact']     = valorInicialfact;
    data['ValorDevueltofact']    = valorDevueltofact;
    data['TotalPricefact']       = totalPricefact;
    data['id_user']              = idUser;
    data['DiscPrcnt']            = discPrcnt;
    data['DocType']              = docType;
    data['DocDate']              = docDate;
    data['CardCode']             = cardCode;
    data['NumAtCard']            = numAtCard;
    data['SlpCode']              = slpCode;
    data['Series']               = series;
    data['ShipToCode']           = shipToCode;
    data['Project']              = project;
    data['CashAcct']             = cashAcct;
    data['Descargado']           = descargado;
    return data;
  }
}
