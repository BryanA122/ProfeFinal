import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:mi_app_flutter/pages/mio_detalle.dart';
import 'package:mi_app_flutter/services/mi_servicio.dart';
import 'package:mi_app_flutter/utils/confirmacion.dart';

class MioEventos extends StatefulWidget {
  const MioEventos({super.key});

  @override
  State<MioEventos> createState() => _MioEventosState();
}

class _MioEventosState extends State<MioEventos> {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: FlexColor.barossaDarkSecondaryVariant,
      appBar: AppBar(
        title: Text("Mis eventos"),
      ),
      body: StreamBuilder(
        stream: MiServicio().eventosPorAutor(user!.email!),
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          var eventos = snapshot.data!.docs; //variabvle con mis datos(documentos)
          
          return ListView.builder(
            itemCount: eventos.length, // veo el largo del documento
            itemBuilder: (context, index) { // el index recorre
              return Slidable(
                endActionPane: ActionPane(
                  motion: ScrollMotion(),
                  children: [
                    SlidableAction(
                      backgroundColor: Colors.red,
                      icon: Icons.delete,
                      label: "Borrar",
                      onPressed: (context) async {
                        bool confirmar = await AppUtils.mensaje(
                          context,
                          "Eliminar evento",
                          "¿Estás seguro de que deseas borrar este evento?",
                        );

                        if (confirmar) {
                          await MiServicio().borrarEvento(eventos[index].id);
                        }
                      },
                    ),
                  ],
                ),
                child: Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  child: ListTile(
                    tileColor: FlexColor.amberDarkPrimary,
                    title: Text(eventos[index]['Titulo']),
                    trailing: Icon(Icons.info_rounded),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MioDetalle(
                            titulo: eventos[index]['Titulo'], // paso el dato/la posicion / y mi campo
                            autor: eventos[index]['Autor'],
                            categoria: eventos[index]['Categoria'],
                            lugar: eventos[index]['Lugar'],
                            fecha: (eventos[index]['Fecha'] as Timestamp).toDate(),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
