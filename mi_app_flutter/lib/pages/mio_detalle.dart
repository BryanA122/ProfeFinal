import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MioDetalle extends StatelessWidget {
  final String titulo;
  final String autor;
  final String categoria;
  final String lugar;
  final DateTime fecha;

  const MioDetalle({
    super.key,
    required this.titulo,
    required this.autor,
    required this.categoria,
    required this.lugar,
    required this.fecha,
  });

  String formatearFecha(DateTime fecha) {
    return DateFormat("dd/MM/yyyy HH:mm").format(fecha);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlexColor.barossaDarkSecondaryVariant,
      appBar: AppBar(
        title: Text("Detalle del evento"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Título: $titulo",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),
            Text("Autor: $autor"),
            SizedBox(height: 6),
            Text("Categoría: $categoria"),
            SizedBox(height: 6),
            Text("Lugar: $lugar"),
            SizedBox(height: 6),

            Text("Fecha: ${formatearFecha(fecha)}"),
          ],
        ),
      ),
    );
  }
}
