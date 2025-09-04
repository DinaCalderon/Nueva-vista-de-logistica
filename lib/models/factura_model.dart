class DetallesFactura {
  List<Detalles>? detalles;

  DetallesFactura({this.detalles});

  DetallesFactura.fromJson(Map<String, dynamic> json) {
    if (json['detalles'] != null) {
      detalles = <Detalles>[];
      json['detalles'].forEach((v) {
        detalles!.add(Detalles.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (detalles != null) {
      data['detalles'] = detalles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Detalles {
  String ? docEntry;
  String ? itemCode;
  String ? quantity;

  Detalles({this.docEntry, this.itemCode, this.quantity});

  Detalles.fromJson(Map<String, dynamic> json) {
    docEntry = json['DocEntry'];
    itemCode = json['ItemCode'];
    quantity = json['Quantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DocEntry'] = docEntry;
    data['ItemCode'] = itemCode;
    data['Quantity'] = quantity;
    return data;
  }
}