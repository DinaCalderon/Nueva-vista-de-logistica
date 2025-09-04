class Voucher {
  List<Comprobante>? comprobante;

  Voucher({this.comprobante});

  Voucher.fromJson(Map<String, dynamic> json) {
    if (json['comprobante'] != null) {
      comprobante = <Comprobante>[];
      json['comprobante'].forEach((v) {
        comprobante!.add(Comprobante.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (comprobante != null) {
      data['comprobante'] = comprobante!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Comprobante {
  String ? original;
  String ? valorAnterior;
  String ? picking;
  String ? banco;
  String ? numero;
  String ? valor;
  String ? fecha;
  String ? imagen;
  String ? observaciones;

  Comprobante({this.valorAnterior, this.original, this.picking, this.numero, this.valor, this.imagen, this.banco, this.fecha, this.observaciones});

  Comprobante.fromJson(Map<String, dynamic> json) {
    picking   = json['picking'];
    banco     = json['banco'];
    numero    = json['numero'];
    valor     = json['valor'];
    fecha     = json['fecha'];
    imagen    = json['imagen'];
    observaciones = json['observaciones'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['picking']   = picking;
    data['banco']     = banco;
    data['numero']    = numero;
    data['valor']     = valor;
    data['fecha']     = fecha;
    data['imagen']    = imagen;
    data['observaciones'] = observaciones;
    return data;
  }
}