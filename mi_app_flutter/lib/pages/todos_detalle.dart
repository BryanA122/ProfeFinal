import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TodosDetalle extends StatelessWidget {
  final String titulo; //las variabeles de la vetnana anterior
  final String autor;
  final String categoria;
  final DateTime fecha;
  final String lugar;

  const TodosDetalle({
    super.key, //constructores requeridos
    required this.titulo,
    required this.autor,
    required this.categoria,
    required this.fecha,
    required this.lugar,
  });

  String formatearFecha(DateTime fecha) {
    return DateFormat("dd/MM/yyyy HH:mm").format(fecha);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlexColor.barossaDarkSecondaryVariant,
      appBar: AppBar(title: Text("Detalles del Evento")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Título: $titulo",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Text("Autor: $autor", style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text("Categoría: $categoria", style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text("Lugar: $lugar", style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),

            Text(
              "Fecha: ${formatearFecha(fecha)}",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
