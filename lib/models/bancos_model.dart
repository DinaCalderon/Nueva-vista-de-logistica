class Bancos {
  String             ? version;
  String             ? iOSversion;
  int                ? calidadImgs;
  String             ? url;
  String             ? urlEfectivo;
  int                ? topeEfectivo;
  String             ? apiVersion;
  String             ? urlPruebas;
  String             ? upgradeAndroid;
  String             ? upgradeIos;
  String             ? dirFormulario;
  double             ? reteFuente;
  bool               ? hayReenvios;
  bool               ? reenvSoloBase;
  List<ListaBancos>  ? listaBancos;
  List<CodsEfectivo> ? codsEfectivo;
  List<Comenta>      ? comenta;

  Bancos({
    this.version,
    this.hayReenvios,
    this.reenvSoloBase,
    this.iOSversion,
    this.calidadImgs,
    this.url,
    this.urlEfectivo,
    this.topeEfectivo,
    this.apiVersion,
    this.urlPruebas,
    this.upgradeAndroid,
    this.upgradeIos,
    this.listaBancos,
    this.codsEfectivo,
    this.dirFormulario,
    this.reteFuente,
    this.comenta
  });

  Bancos.fromJson(Map<String, dynamic> json) {
    version        = json['version'];
    iOSversion     = json['iOSversion'];
    hayReenvios    = json['hayReenvios'];
    reenvSoloBase  = json['reenvSoloBase'];
    calidadImgs    = json['calidadImgs'];
    url            = json['url'];
    urlEfectivo    = json['urlEfectivo'];
    topeEfectivo   = json['topeEfectivo'];
    apiVersion     = json['apiVersion'];
    upgradeAndroid = json['upgradeAndroid'];
    upgradeIos     = json['upgradeIos'];
    urlPruebas     = json['urlPruebas'];
    dirFormulario  = json['dirFormulario'];
    reteFuente     = json['reteFuente'];
    if (json['listaBancos'] != null) {
      listaBancos = <ListaBancos>[];
      json['listaBancos'].forEach((v) {
        listaBancos!.add(ListaBancos.fromJson(v));
      });
    }
    if (json['codsEfectivo'] != null) {
      codsEfectivo = <CodsEfectivo>[];
      json['codsEfectivo'].forEach((v) {
        codsEfectivo!.add(CodsEfectivo.fromJson(v));
      });
    }
    if (json['comenta'] != null) {
      comenta = <Comenta>[];
      json['comenta'].forEach((v) {
        comenta!.add(Comenta.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['version']        = version;
    data['iOSversion']     = iOSversion;
    data['calidadImgs']    = calidadImgs;
    data['hayReenvios']    = hayReenvios;
    data['reenvSoloBase']  = reenvSoloBase;
    data['url']            = url;
    data['urlEfectivo']    = urlEfectivo;
    data['topeEfectivo']   = topeEfectivo;
    data['apiVersion']     = apiVersion;
    data['upgradeAndroid'] = upgradeAndroid;
    data['upgradeIos']     = upgradeIos;
    data['dirFormulario']  = dirFormulario;
    data['urlPruebas']     = urlPruebas;
    data['reteFuente']     = reteFuente;
    if (listaBancos != null) {
      data['listaBancos']  = listaBancos!.map((v) => v.toJson()).toList();
    }
    if (codsEfectivo != null) {
      data['codsEfectivo'] = codsEfectivo!.map((v) => v.toJson()).toList();
    }
    if (comenta != null) {
      data['comenta']      = comenta!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CloudInfo {
  String ? name;
  String ? data;

  CloudInfo({this.name, this.data});

  CloudInfo.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['data'] = data;
    return data;
  }
}

class ListaBancos {
  String ? codBanco;
  String ? banco;

  ListaBancos({this.codBanco, this.banco});

  ListaBancos.fromJson(Map<String, dynamic> json) {
    codBanco = json['codBanco'];
    banco    = json['banco'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['codBanco'] = codBanco;
    data['banco']    = banco;
    return data;
  }
}

class CodsEfectivo {
  String ? cuenta;
  String ? cede;

  CodsEfectivo({
    this.cuenta,
    this.cede
  });

  CodsEfectivo.fromJson(Map<String, dynamic> json) {
    cuenta = json['cuenta'];
    cede   = json['cede'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cuenta'] = cuenta;
    data['cede']   = cede;
    return data;
  }
}

class Comenta {
  String? codComentario;
  String? comentario;

  Comenta({
    this.codComentario, 
    this.comentario
  });

  Comenta.fromJson(Map<String, dynamic> json) {
    codComentario = json['codComentario'];
    comentario    = json['comentario'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['codComentario'] = codComentario;
    data['comentario']    = comentario;
    return data;
  }
}