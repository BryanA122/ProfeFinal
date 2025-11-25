import 'package:flutter/material.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';

class AppUtils {
  static Future<bool> mensaje(
    BuildContext context,
    String titulo,
    String mensaje,
  ) async {
    final resultado = await showDialog<bool>(
      barrierDismissible: false, // para que no cierre el dialogo
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: FlexColor.amberDarkPrimary,
          title: Text(titulo),
          content: Text(mensaje),
          actions: [
            ElevatedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: FlexColor.redDarkPrimary),
              ),
              child: Text(
                'Cancelar y mantener evento',
                style: TextStyle(
                  color: FlexColor.blackWhiteLightTertiary,
                ),
              ),
              onPressed: () => Navigator.pop(context, false), // el boleano es falso y no se activa el borrado
            ),
            ElevatedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: FlexColor.redDarkPrimary),
              ),
              child: Text(
                'Confirmar Borrado',
                style: TextStyle(
                  color: FlexColor.blackWhiteLightTertiary,
                ),
              ),
              onPressed: () => Navigator.pop(context, true), // el booleno es verdadero y si borra
            ),
          ],
        );
      },
    );
    return resultado ?? false; //doble ?? para devolver un bool y nunca null
  }
}
