class PickEdited {
  String        ? uHBTCodAlistamient;
  String        ? docNum;
  List<DetalleEdited> ? detalleEdited;

  PickEdited({
    this.uHBTCodAlistamient,
    this.docNum,
    this.detalleEdited
  });

  PickEdited.fromJson(Map<String, dynamic> json) {
    uHBTCodAlistamient = json['U_HBT_CodAlistamient'];
    docNum             = json['DocNum'];
    if (json['detalleEdited'] != null) {
      detalleEdited = <DetalleEdited>[];
      json['detalleEdited'].forEach((v) {
        detalleEdited!.add(DetalleEdited.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['U_HBT_CodAlistamient'] = uHBTCodAlistamient;
    data['DocNum']               = docNum;
    if (detalleEdited != null) {
      data['detalleEdited'] = detalleEdited!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DetalleEdited {
  String? itemCode;
  String? quantity;

  DetalleEdited({
    this.itemCode,
    this.quantity,
  });

  DetalleEdited.fromJson(Map<String, dynamic> json) {
    itemCode   = json['ItemCode'];
    quantity   = json['Quantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ItemCode']   = itemCode;
    data['Quantity']   = quantity;
    return data;
  }
}