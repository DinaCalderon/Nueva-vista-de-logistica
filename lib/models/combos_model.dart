class RtaCombo {
  String       ? status;
  List<Combos> ? combos;

  RtaCombo({
    this.status,
    this.combos
  });

  RtaCombo.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['combos'] != null) {
      combos = <Combos>[];
      json['combos'].forEach((v) {
        combos!.add(Combos.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (combos != null) {
      data['combos'] = combos!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Combos {
  String      ? idCombo;
  bool        ? esBase;
  List<Items> ? items;

  Combos({
    this.idCombo,
    this.esBase,
    this.items
  });

  Combos.fromJson(Map<String, dynamic> json) {
    idCombo = json['idCombo'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['idCombo'] = idCombo;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String ? code;
  String ? item;
  String ? quantity;

  Items({
    this.code, 
    this.item, 
    this.quantity
  });

  Items.fromJson(Map<String, dynamic> json) {
    code     = json['code'];
    item     = json['item'];
    quantity = json['quantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code']     = code;
    data['item']     = item;
    data['quantity'] = quantity;
    return data;
  }
}