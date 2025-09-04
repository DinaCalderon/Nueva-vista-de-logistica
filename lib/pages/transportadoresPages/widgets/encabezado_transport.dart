import 'package:flutter/material.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/pages/widgets/logout_button.dart';
import 'package:contados_logistica/utils/the_theme.dart';

Widget encabezadoTransport(String titulo, BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Image.asset(
        'assets/imgs/logo.png',
        height: sh(0.05, context),
        fit: BoxFit.fitHeight,
      ),
      Text(
        titulo,
        style: TextStyle(
          fontSize: sh(0.02, context),
          fontWeight: FontWeight.bold,
          color: miTheme.secundary
        ),
      ),
      regresa(context),
    ],
  );
}