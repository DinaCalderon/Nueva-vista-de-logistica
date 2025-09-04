class ValorNotaCredito {
  String? status;
  String? message;
  int? saldoNota;

  ValorNotaCredito({this.status, this.message, this.saldoNota});

  ValorNotaCredito.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    saldoNota = json['saldoNota'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status']    = status;
    data['message']   = message;
    data['saldoNota'] = saldoNota;
    return data;
  }
}
