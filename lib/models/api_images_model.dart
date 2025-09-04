class ApiImages {
  int?    codigo;
  String? status;
  String? message;
  List<PicksFaltaDinero>? picksFaltaDinero;
  List<PicksImagenesErradas>? picksImagenesErradas;

  ApiImages({
    this.codigo,
    this.status,
    this.message,
    this.picksFaltaDinero,
    this.picksImagenesErradas
  });

  ApiImages.fromJson(Map<String, dynamic> json) {
    codigo  = int.parse('${json['codigo']}'.split('.')[0]);
    status  = json['status'];
    message = json['message'];
    if (json['PicksFaltaDinero'] != null) {
      picksFaltaDinero = <PicksFaltaDinero>[];
      for(final i in json['PicksFaltaDinero']){
        picksFaltaDinero!.add(PicksFaltaDinero.fromJson(i));
      }
    }
    if (json['PicksImagenesErradas'] != null) {
      picksImagenesErradas = <PicksImagenesErradas>[];
      for(final i in json['PicksImagenesErradas']){
        picksImagenesErradas!.add(PicksImagenesErradas.fromJson(i));
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['codigo']  = codigo;
    data['status']  = status;
    data['message'] = message;
    if (picksFaltaDinero != null) {
      data['PicksFaltaDinero'] =
      picksFaltaDinero!.map((v) => v.toJson()).toList();
    }
    if (picksImagenesErradas != null) {
      data['PicksImagenesErradas'] =
      picksImagenesErradas!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PicksFaltaDinero {
  int? pick;
  double? faltante;
  String? sistema;
  List<ValorFacturas>? valorFacturas;

  PicksFaltaDinero({this.pick, this.faltante, this.valorFacturas});

  PicksFaltaDinero.fromJson(Map<String, dynamic> json) {
    pick     = int.parse('${json['pick']}'.split('.')[0]);
    sistema  = json['sistema'];
    faltante = double.parse('${json['faltante']}');
    if (json['valorFacturas'] != null) {
      valorFacturas = <ValorFacturas>[];
      for(final i in json['valorFacturas']){
        valorFacturas!.add(ValorFacturas.fromJson(i));
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pick']     = pick;
    data['sistema']  = sistema;
    data['faltante'] = faltante;
    if (valorFacturas != null) {
      data['valorFacturas'] =
      valorFacturas!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ValorFacturas {
  String? cardCode;
  double? totalFacturas;

  ValorFacturas({this.cardCode, this.totalFacturas});

  ValorFacturas.fromJson(Map<String, dynamic> json) {
    cardCode = json['CardCode'];
    totalFacturas = double.parse(json['total_facturas'].toString().split('.')[0]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardCode'] = cardCode;
    data['total_facturas'] = totalFacturas;
    return data;
  }
}

class PicksImagenesErradas {
  int? pick;
  List<Comprobantes>? comprobantes;

  PicksImagenesErradas({
    this.pick, 
    this.comprobantes
  });

  PicksImagenesErradas.fromJson(Map<String, dynamic> json) {
    pick = int.parse('${json['pick']}'.split('.')[0]);
    if (json['comprobantes'] != null) {
      comprobantes = <Comprobantes>[];
      for(final i in json['comprobantes']){
        comprobantes!.add(Comprobantes.fromJson(i));
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pick'] = pick;
    if (comprobantes != null) {
      data['comprobantes'] = comprobantes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Comprobantes {
  String? numero;
  String? valor;
  String? url;
  String? pick;

  Comprobantes({
    this.numero, 
    this.valor,
    this.url,
    this.pick
  });

  Comprobantes.fromJson(Map<String, dynamic> json) {
    numero = json['numero'];
    valor = json['valor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['numero'] = numero;
    data['valor'] = valor;
    return data;
  }
}