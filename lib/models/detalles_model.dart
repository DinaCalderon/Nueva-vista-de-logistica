class LogisticaFacturas {
  String? status;
  String? message;
  String? docNum;
  List<DataDetalle>? data;

  LogisticaFacturas({this.status, this.message, this.docNum, this.data});

  LogisticaFacturas.fromJson(Map<String, dynamic> json) {
    status  = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DataDetalle>[];
      json['data'].forEach((v) {
        data!.add(DataDetalle.fromJson(v));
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

class DataDetalle {
  int    ? id;
  int    ? idOrin;
  String ? docEntry;
  String ? docNum;
  String ? itemCode;
  String ? falta;
  String ? limit;
  String ? quantity;
  String ? cantdev;
  String ? total;
  String ? uHBTCodAlistamient;
  String ? description;
  String ? createdAt;
  String ? updatedAt;
  String ? estado;
  String ? estadoIni;
  bool   ? muestra;
  bool   ? deta;
  bool   ? detas;
  bool   ? razon;
  bool   ? verLista;
  List<int> ? ids;
  List<String> ? devs;

  DataDetalle({
    this.id,
    this.docEntry,
    this.docNum,
    this.itemCode,
    this.falta    = '0',
    this.limit    = '0',
    this.quantity = '0',
    this.cantdev  = '0',
    this.total    = '0',
    this.uHBTCodAlistamient,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.idOrin,
    this.estado,
    this.estadoIni,
    this.muestra  = false,
    this.deta     = false,
    this.detas    = false,
    this.razon    = false,
    this.verLista = false,
    this.ids,
    this.devs
  });

  DataDetalle.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}