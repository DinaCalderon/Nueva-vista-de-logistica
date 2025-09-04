class SyncPedido {
  List<Cabecera>? cabecera;

  SyncPedido({this.cabecera});

  SyncPedido.fromJson(Map<String, dynamic> json) {
    if (json['cabecera'] != null) {
      cabecera = <Cabecera>[];
      json['cabecera'].forEach((v) {
        cabecera!.add(Cabecera.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (cabecera != null) {
      data['cabecera'] = cabecera!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Cabecera {
  String? uHBTCodAlistamient;
  String? uHBTPLaca;
  String? cantFacturas;
  String? valorInicial;
  String? valorDevuelto;
  String? totalPrice;
  String? docEntry;
  String? sede;
  String? conductor;
  String? idUser;
  String? docNum;
  String? comments;
  String? valorInicialfact;
  String? valorDevueltofact;
  String? totalPricefact;

  Cabecera(
      {this.uHBTCodAlistamient,
      this.uHBTPLaca,
      this.cantFacturas,
      this.valorInicial,
      this.valorDevuelto,
      this.totalPrice,
      this.docEntry,
      this.sede,
      this.conductor,
      this.idUser,
      this.docNum,
      this.comments,
      this.valorInicialfact,
      this.valorDevueltofact,
      this.totalPricefact});

  Cabecera.fromJson(Map<String, dynamic> json) {
    uHBTCodAlistamient = json['U_HBT_CodAlistamient'];
    uHBTPLaca          = json['U_HBT_PLaca'];
    cantFacturas       = json['Cant_Facturas'];
    valorInicial       = json['Valor_Inicial'];
    valorDevuelto      = json['ValorDevuelto'];
    totalPrice         = json['TotalPrice'];
    docEntry           = json['DocEntry'];
    sede               = json['Sede'];
    conductor          = json['Conductor'];
    idUser             = json['id_user'];
    docNum             = json['DocNum'];
    comments           = json['Comments'];
    valorInicialfact   = json['ValorInicialfact'];
    valorDevueltofact  = json['ValorDevueltofact'];
    totalPricefact     = json['TotalPricefact'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['U_HBT_CodAlistamient']    = uHBTCodAlistamient;
    data['U_HBT_PLaca']             = uHBTPLaca;
    data['Cant_Facturas']           = cantFacturas;
    data['Valor_Inicial']           = valorInicial;
    data['ValorDevuelto']           = valorDevuelto;
    data['TotalPrice']              = totalPrice;
    data['DocEntry']                = docEntry;
    data['Sede']                    = sede;
    data['Conductor']               = conductor;
    data['id_user']                 = idUser;
    data['DocNum']                  = docNum;
    data['Comments']                = comments;
    data['ValorInicialfact']        = valorInicialfact;
    data['ValorDevueltofact']       = valorDevueltofact;
    data['TotalPricefact']          = totalPricefact;
    return data;
  }
}