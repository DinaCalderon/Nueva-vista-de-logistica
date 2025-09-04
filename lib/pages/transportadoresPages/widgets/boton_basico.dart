import 'package:flutter/material.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/utils/the_theme.dart';

///ENTREGO UN BOTÓN CON UN TEXTO DETERMINADO
Widget botonBasico (String data, BuildContext context) => Container(
  padding: EdgeInsets.all(sw(0.02, context)),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(sw(0.02, context)),
    color: miTheme.third
  ),
  child: Text(
    data, style: TextStyle(
      color: miTheme.primary,
      fontWeight: FontWeight.bold,
      fontSize: sh(0.02, context)
    ),
  ),
);

///ENTREGO UN BOTÓN CON UN TEXTO DETERMINADO
Widget botonBasico2 (String data, BuildContext context) => Container(
  padding: EdgeInsets.all(sw(0.02, context)),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(sw(0.02, context)),
    color: miTheme.primary
  ),
  child: Text(
    data, style: TextStyle(
      color: miTheme.white,
      fontWeight: FontWeight.bold,
      fontSize: sh(0.02, context)
    ),
  ),
);