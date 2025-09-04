class PickData {
  String     ? status;
  String     ? message;
  List<Data> ? data;

  PickData({this.status, this.message, this.data});

  PickData.fromJson(Map<String, dynamic> json) {
    status  = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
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

class Data {
  String ? uHBTCodAlistamient;
  String ? docEntry;
  String ? docNum;
  String ? docDate;
  String ? cardCode;
  String ? cardName;
  String ? slpCode;
  String ? extraMonth;
  String ? extraDays;
  String ? groupNum;
  String ? docType;
  String ? series;
  String ? project;
  String ? numAtCard;
  String ? docTotal;
  String ? discPrcnt;
  bool   ? checked;
  String ? comentario;
  bool   ? vencido;
  bool   ? esBase;
  bool   ? credito;
  bool   ? prontoPago;
  bool   ? queDevs;
  String ? canalComercial;
  String ? retencion;
  String ? sistemaOrigen;
  List<Detalle>? detalle;

  Data({
    this.uHBTCodAlistamient,
    this.docEntry,
    this.docNum,
    this.docDate,
    this.cardCode,
    this.cardName,
    this.slpCode,
    this.extraMonth = '0',
    this.extraDays = '0',
    this.groupNum,
    this.docType,
    this.series,
    this.project,
    this.numAtCard,
    this.docTotal,
    this.discPrcnt,
    this.checked = false,
    this.comentario,
    this.vencido,
    this.esBase,
    this.credito = false,
    this.prontoPago = false,
    this.queDevs = false,
    this.canalComercial,
    this.retencion,
    this.sistemaOrigen,
    this.detalle,
  });

  Data.fromJson(Map<String, dynamic> json) {
    uHBTCodAlistamient = json['U_HBT_CodAlistamient'];
    docEntry           = json['DocEntry'];
    docNum             = json['DocNum'];
    docDate            = json['DocDate'];
    cardCode           = json['CardCode'];
    cardName           = json['CardName'];
    slpCode            = json['SlpCode'];
    extraMonth         = json['ExtraMonth'];
    extraDays          = json['ExtraDays'];
    groupNum           = json['GroupNum'];
    docType            = json['DocType'];
    series             = json['Series'];
    project            = json['Project'];
    numAtCard          = json['NumAtCard'];
    docTotal           = json['DocTotal'];
    discPrcnt          = json['DiscPrcnt'];
    vencido            = json['vencido'];
    canalComercial     = json['CanalComercial'];
    sistemaOrigen      = json['SistemaOrigen'];
    retencion          = json['Retencion'];
    if (json['detalle'] != null) {
      detalle = <Detalle>[];
      json['detalle'].forEach((v) {
        detalle!.add(Detalle.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['U_HBT_CodAlistamient'] = uHBTCodAlistamient;
    data['DocEntry']             = docEntry;
    data['DocNum']               = docNum;
    data['DocDate']              = docDate;
    data['CardCode']             = cardCode;
    data['CardName']             = cardName;
    data['SlpCode']              = slpCode;
    data['ExtraMonth']           = extraMonth;
    data['ExtraDays']            = extraDays;
    data['GroupNum']             = groupNum;
    data['DocType']              = docType;
    data['Series']               = series;
    data['Project']              = project;
    data['NumAtCard']            = numAtCard;
    data['DocTotal']             = docTotal;
    data['DiscPrcnt']            = discPrcnt;
    data['vencido']              = vencido;
    data['CanalComercial']       = canalComercial;
    data['SistemaOrigen']        = sistemaOrigen;
    data['Retencion']            = retencion;
    if (detalle != null) {
      data['detalle'] = detalle!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Detalle {
  String ? docEntry;
  String ? itemCode;
  String ? ean;
  String ? dscription;
  String ? slpCode;
  String ? docNum;
  String ? whsCode;
  String ? ocrCode;
  String ? baseType;
  String ? baseEntry;
  String ? baseLine;
  String ? lineNum;
  String ? taxCode;
  String ? limit;
  String ? quantity;
  String ? price;
  String ? vatPrcnt;
  String ? discPrcnt;
  String ? lineTotal;
  String ? gTotal;
  String ? priceAfVat;
  String ? subTotal;
  String ? vatSum;
  String ? comentarioRuta;
  String ? taxOnly;
  bool   ? muestra;
  double ? tax;
  double ? descu;

  Detalle({
    this.docEntry,
    this.itemCode,
    this.ean,
    this.dscription,
    this.slpCode,
    this.docNum,
    this.whsCode,
    this.ocrCode,
    this.baseType,
    this.baseEntry,
    this.baseLine,
    this.lineNum,
    this.taxCode,
    this.limit,
    this.quantity,
    this.price,
    this.vatPrcnt,
    this.discPrcnt,
    this.lineTotal,
    this.gTotal,
    this.priceAfVat,
    this.muestra,
    this.subTotal,
    this.comentarioRuta,
    this.vatSum,
    this.tax = 0.0,
    this.descu = 0.0,
    this.taxOnly
  });

  Detalle.fromJson(Map<String, dynamic> json) {
    docEntry       = json['DocEntry'];
    itemCode       = json['ItemCode'];
    ean            = json['EAN'];
    dscription     = json['Dscription'];
    slpCode        = json['SlpCode'];
    docNum         = json['DocNum'];
    whsCode        = json['WhsCode'];
    ocrCode        = json['OcrCode'];
    baseType       = json['BaseType'];
    baseEntry      = json['BaseEntry'];
    baseLine       = json['BaseLine'];
    lineNum        = json['LineNum'];
    taxCode        = json['TaxCode'];
    quantity       = json['Quantity'];
    price          = json['Price'];
    vatPrcnt       = json['VatPrcnt'];
    discPrcnt      = json['DiscPrcnt'];
    lineTotal      = json['LineTotal'];
    gTotal         = json['GTotal'];
    priceAfVat     = json['PriceAfVat'];
    vatSum         = json['VatSum'];
    taxOnly        = json['TaxOnly'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DocEntry']      = docEntry;
    data['ItemCode']      = itemCode;
    data['EAN']           = ean;
    data['Dscription']    = dscription;
    data['SlpCode']       = slpCode;
    data['DocNum']        = docNum;
    data['WhsCode']       = whsCode;
    data['OcrCode']       = ocrCode;
    data['BaseType']      = baseType;
    data['BaseEntry']     = baseEntry;
    data['BaseLine']      = baseLine;
    data['LineNum']       = lineNum;
    data['TaxCode']       = taxCode;
    data['Quantity']      = quantity;
    data['Price']         = price;
    data['VatPrcnt']      = vatPrcnt;
    data['DiscPrcnt']     = discPrcnt;
    data['LineTotal']     = lineTotal;
    data['GTotal']        = gTotal;
    data['PriceAfVat']    = priceAfVat;
    data['TaxOnly']       = taxOnly;
    return data;
  }
}