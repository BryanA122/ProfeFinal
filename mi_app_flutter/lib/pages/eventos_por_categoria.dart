import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:mi_app_flutter/services/mi_servicio.dart';
import 'todos_detalle.dart'; // 

class EventosPorCategoria extends StatelessWidget {
  final String categoriaSeleccionada;

  const EventosPorCategoria({
    super.key,
    required this.categoriaSeleccionada,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlexColor.barossaDarkSecondaryVariant,
      appBar: AppBar(
        title: Text("Eventos: $categoriaSeleccionada"),
      ),
      body: StreamBuilder(
        stream: MiServicio().eventosPorCategoria(categoriaSeleccionada),
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          var eventos = snapshot.data!.docs; // tener datos de los documentos

          return ListView.separated(
            padding: EdgeInsets.all(10),
            separatorBuilder: (context, index) => SizedBox(height: 10),
            itemCount: eventos.length, // veo el largo de los documentos
            itemBuilder: (context, index) { // meto el index pa que recorraa
              return Card(
                elevation: 3,
                child: ListTile(
                  tileColor: FlexColor.amberDarkPrimary,
                  title: Text(
                    eventos[index]['Titulo'], //que me muestre el dato que quiero
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(Icons.info_rounded),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TodosDetalle(
                          titulo: eventos[index]['Titulo'], //le paso los parametros que usare en la pagina de detalles que serna requierd
                          autor: eventos[index]['Autor'],
                          categoria: eventos[index]['Categoria'],
                          fecha: (eventos[index]['Fecha'] as Timestamp).toDate(),
                          lugar: eventos[index]['Lugar'],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
