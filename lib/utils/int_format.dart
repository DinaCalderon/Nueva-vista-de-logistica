extension DecimalDivide on String {

  /// AGREGA DECIMALES A UN NÚMERO EN FORMATO STRING
  String formatDecimal() {

    // AQUÍ SE GUARDA EL VALOR A ENTREGAR
    var rta = '';
    // VARIABLE ORIGINAL EN ORDEN INVERTIDO
    final vInvertido = split('').reversed.toList(growable: true);
    // CONTEO PARA MILES
    var k = 0;
    // CONTEO PARA MILLONES
    var m = 0;

    for (var i = 0; i < vInvertido.length; i++) {
      k ++;
      rta = vInvertido[i] + rta;
      if (k == 3 && vInvertido.length-(i+2)>0) {
        m ++;
        if (m == 2) {
          m   = 0;
          k   = 0;
          rta = '\'$rta';
        } else {
          k   = 0;
          rta = '.$rta';
        }
        
      }
    }
    return rta;
  }
}