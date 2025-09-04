import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contados_logistica/functions/responsive_size.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';
import 'package:contados_logistica/utils/the_theme.dart';

final elFiltro = TextEditingController();
Widget filtro(BuildContext context) {
  final hacer = Provider.of<PickingsProvider>(context, listen: true);
  elFiltro.addListener(() {
    hacer.modifyFiltro(elFiltro.text);
    hacer.filtrarPicks(elFiltro.text);
    hacer.filtrarPicksOnDB(elFiltro.text);
  });
  return AnimatedContainer(
    duration: const Duration(milliseconds: 250),
    width: elSizeW,
    height: elSizeH,
    // padding: EdgeInsets.all(sw(0.02, context)),
    decoration: BoxDecoration(
      color: miTheme.primary,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
          blurRadius: 10,
          offset: const Offset(0, 5),
        )
      ],
    ),
    onEnd: () => hacer.cambiaSize(false),
    child: resizeBuscar ? Container() : elSizeW == 35.0 ?
    GestureDetector(
      onTap: () => elSizeW  < sw(0.5, context) ? hacer.changeSize(sh(0.025, context), sw(0.5, context), true) : null,
      child: Icon(
        Icons.manage_search,
        color: miTheme.light,
      ),
    ) :
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          width: sw(0.4, context),
          height: sh(0.04, context),
          child: TextField(
            controller: elFiltro,
            keyboardType: TextInputType.text,
            style: TextStyle(
              fontSize: sh(0.025, context),
              color: miTheme.primary
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: miTheme.light.withAlpha(240),
              disabledBorder : InputBorder.none,
              border         : const OutlineInputBorder(
                borderSide : BorderSide.none
              ),
            ),
            autofocus: true,
          ),
        ),
        GestureDetector(
          onTap: () {
            hacer.changeSize(sh(0.025, context), sw(0.5, context), false);
          },
          child: Icon(
            Icons.play_arrow_sharp,
            color: miTheme.light,
          )
        )
      ],
    )
  );
}

final elFiltroDetalles = TextEditingController();
Widget filtroDetalles(BuildContext context) {
  final hacer = Provider.of<PickingsProvider>(context, listen: true);
  return AnimatedContainer(
    duration: const Duration(milliseconds: 250),
    width: elSizeWDetas,
    height: elSizeHDetas,
    // padding: EdgeInsets.all(sw(0.02, context)),
    decoration: BoxDecoration(
      color: miTheme.primary,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
          blurRadius: 10,
          offset: const Offset(0, 5),
        )
      ],
    ),
    onEnd: () => hacer.cambiaSizeDetas(false),
    child: resizeBuscarDetas ? Container() : elSizeWDetas == 35.0 ?
    GestureDetector(
      onTap: () => elSizeWDetas < sw(0.5, context) ? hacer.changeSizeDetas(sh(0.025, context), sw(0.5, context), true) : null,
      child: Icon(
        Icons.manage_search,
        color: miTheme.light,
      ),
    ) :
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          width: sw(0.4, context),
          height: sh(0.04, context),
          child: TextField(
            controller: elFiltroDetalles,
            keyboardType: TextInputType.text,
            onChanged: (v) => hacer.modifyFiltroDetalles(v),
            style: TextStyle(
              fontSize: sh(0.025, context),
              color: miTheme.primary
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: miTheme.light.withAlpha(240),
              disabledBorder : InputBorder.none,
              border         : const OutlineInputBorder(
                borderSide : BorderSide.none
              ),
            ),
            autofocus: true,
          ),
        ),
        GestureDetector(
          onTap: () {
            hacer.changeSizeDetas(sh(0.025, context), sw(0.5, context), false);
          },
          child: Icon(
            Icons.play_arrow_sharp,
            color: miTheme.light,
          )
        )
      ],
    )
  );
}

final elFiltroLogistica = TextEditingController();

Widget filtroLogistica(BuildContext context) {
  final hacer = Provider.of<PickingsProvider>(context, listen: true);
  elFiltroLogistica.addListener(() {
    hacer.modifyListaConductores(elFiltroLogistica.text);
  });
  return AnimatedContainer(
    duration: const Duration(milliseconds: 250),
    width: elSizeW,
    height: elSizeH,
    // padding: EdgeInsets.all(sw(0.02, context)),
    decoration: BoxDecoration(
      color: miTheme.primary,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: const Color.fromARGB(255, 37, 47, 59).withValues(alpha: 0.3),
          blurRadius: 10,
          offset: const Offset(0, 5),
        )
      ],
    ),
    onEnd: () => hacer.cambiaSize(false),
    child: resizeBuscar ? Container() : elSizeW == 35.0 ?
    GestureDetector(
      onTap: () {
        if (elSizeW  < sw(0.5, context)) {
          elFiltroLogistica.clear();
          hacer.changeSize(sh(0.025, context), sw(0.5, context), true);
        }
      },
      child: Icon(
        Icons.manage_search,
        color: miTheme.light,
      ),
    ) :
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          width: sw(0.4, context),
          height: sh(0.04, context),
          child: TextField(
            controller: elFiltroLogistica,
            keyboardType: TextInputType.text,
            style: TextStyle(
              fontSize: sh(0.025, context),
              color: miTheme.primary
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: miTheme.light.withAlpha(240),
              disabledBorder : InputBorder.none,
              border         : const OutlineInputBorder(
                borderSide : BorderSide.none
              ),
            ),
            autofocus: true,
          ),
        ),
        GestureDetector(
          onTap: () {
            if (porConductorTmp.isEmpty) {
              elFiltroLogistica.clear();
            }
            hacer.changeSize(sh(0.025, context), sw(0.5, context), false);
          },
          child: Icon(
            Icons.play_arrow_sharp,
            color: miTheme.light,
          )
        )
      ],
    )
  );
}