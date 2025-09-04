import 'package:contados_logistica/models/detalles_model.dart';

class PorTransportador {
  String ? placa;
  String ? nombre;
  List<String> ? picks;
  List<DataDetalle> ? detalles;
  List<DataDetalle> ? devus;
  List<ComentarioDevuelto> ? comentarios;

  PorTransportador({
    this.placa,
    this.nombre,
    this.picks,
    this.detalles,
    this.devus,
    this.comentarios
  });
}

class ComentarioDevuelto {
  int ? puesto;
  String ? id;
  String ? comentario;
  String ? itemCode;
  String ? factura;

  ComentarioDevuelto({
    this.puesto,
    this.id,
    this.comentario,
    this.itemCode,
    this.factura
  });
}