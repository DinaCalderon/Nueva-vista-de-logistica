class DetasReensEdit {
  String? status;
  String? message;
  List<DetasReens>? detasReens;

  DetasReensEdit({this.status, this.message, this.detasReens});

  DetasReensEdit.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['detasReens'] != null) {
      detasReens = <DetasReens>[];
      json['detasReens'].forEach((v) {
        detasReens!.add(DetasReens.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (detasReens != null) {
      data['detasReens'] = detasReens!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DetasReens {
  int?    id;
  String? docEntry;
  String? docNum;
  String? itemCode;
  String? quantity;
  String? cantdev;
  String? total;
  String? origin;
  String? uHBTCodAlistamient;
  String? description;
  String? createdAt;
  String? updatedAt;
  int?    idOrin;
  String? estado;
  String? comentarioRuta;
  String? estadoDev;
  String? price;
  String? discPrcnt;
  String? whsCode;
  String? slpCode;
  String? ocrCode;
  String? baseType;
  String? baseEntry;
  String? baseLine;
  String? taxCode;
  String? descargado;
  bool? agregado;

  DetasReens({
    this.id,
    this.docEntry,
    this.docNum,
    this.itemCode,
    this.quantity,
    this.cantdev,
    this.total,
    this.origin,
    this.uHBTCodAlistamient,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.idOrin,
    this.estado,
    this.comentarioRuta,
    this.estadoDev,
    this.price,
    this.discPrcnt,
    this.whsCode,
    this.slpCode,
    this.ocrCode,
    this.baseType,
    this.baseEntry,
    this.baseLine,
    this.taxCode,
    this.descargado
  });

  DetasReens.fromJson(Map<String, dynamic> json) {
    id                 = json['id'];
    docEntry           = json['DocEntry'];
    docNum             = json['DocNum'];
    itemCode           = json['ItemCode'];
    quantity           = json['Quantity'];
    cantdev            = json['Cantdev'];
    total              = json['Total'];
    uHBTCodAlistamient = json['U_HBT_CodAlistamient'];
    description        = json['Description'];
    createdAt          = json['created_at'];
    updatedAt          = json['updated_at'];
    idOrin             = json['id_Orin'];
    estado             = json['Estado'];
    comentarioRuta     = json['comentario_ruta'];
    estadoDev          = json['estado_dev'];
    price              = json['Price'];
    discPrcnt          = json['DiscPrcnt'];
    whsCode            = json['WhsCode'];
    slpCode            = json['SlpCode'];
    ocrCode            = json['OcrCode'];
    baseType           = json['BaseType'];
    baseEntry          = json['BaseEntry'];
    baseLine           = json['BaseLine'];
    taxCode            = json['TaxCode'];
    descargado         = json['Descargado'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id']                   = id;
    data['DocEntry']             = docEntry;
    data['DocNum']               = docNum;
    data['ItemCode']             = itemCode;
    data['Quantity']             = quantity;
    data['Cantdev']              = cantdev;
    data['Total']                = total;
    data['U_HBT_CodAlistamient'] = uHBTCodAlistamient;
    data['Description']          = description;
    data['created_at']           = createdAt;
    data['updated_at']           = updatedAt;
    data['id_Orin']              = idOrin;
    data['Estado']               = estado;
    data['comentario_ruta']      = comentarioRuta;
    data['estado_dev']           = estadoDev;
    data['Price']                = price;
    data['DiscPrcnt']            = discPrcnt;
    data['WhsCode']              = whsCode;
    data['SlpCode']              = slpCode;
    data['OcrCode']              = ocrCode;
    data['BaseType']             = baseType;
    data['BaseEntry']            = baseEntry;
    data['BaseLine']             = baseLine;
    data['TaxCode']              = taxCode;
    data['Descargado']           = descargado;
    return data;
  }
}
