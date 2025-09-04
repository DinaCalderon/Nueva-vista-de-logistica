import 'package:contados_logistica/utils/the_theme.dart';
import 'package:flutter/material.dart';
Widget cPro(bool data){
  return CircularProgressIndicator(
    color: data ? miTheme.primary : miTheme.light,
    strokeWidth: 2,
  );
}