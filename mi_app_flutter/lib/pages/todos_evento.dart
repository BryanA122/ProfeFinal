import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:mi_app_flutter/services/mi_servicio.dart';

import 'eventos_por_categoria.dart'; 

class TodosEvento extends StatefulWidget {
  const TodosEvento({super.key});

  @override
  State<TodosEvento> createState() => _TodosEventoState();
}

class _TodosEventoState extends State<TodosEvento> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlexColor.barossaDarkSecondaryVariant,
      appBar: AppBar(
        title: Text("Todos los Eventos"),
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CATEGORÍAS ,Proximamente más',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),

            // CategorAs con FutureBuilder
            Expanded(
              child: FutureBuilder(  //llamo a micategorias
                future: MiServicio().categorias(),
                builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (!snapshot.hasData || snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  var datos = snapshot.data!.docs; //los datos de mi categoira

                  return ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(height: 5),
                    itemCount: datos.length,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(5),
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: FlexColor.redDarkPrimaryContainer,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                          gradient: LinearGradient(
                            colors: [
                              FlexColor.purpleBrownDarkSecondaryContainer,
                              FlexColor.redDarkPrimary,
                            ],
                          ),
                        ),
                        child: ListTile(
                          leading: Image.asset(
                            'assets/images/${datos[index]['Imagen']}', //dato documento/posicion(ej charla)/lo que quiero mostrar 
                            height: 60,
                            width: 60,
                            fit: BoxFit.cover,
                          ),
                          title: Center(
                            child: Text(
                              datos[index]['Categoria'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          subtitle: Center(
                            child: Text(
                              "Revise sus eventos presionando :D",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EventosPorCategoria(
                                  categoriaSeleccionada: datos[index]['Categoria'], // le paso  el nombre de la categoria que hicieron tap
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
            ),

            SizedBox(height: 25),

            Center(
              child: Column(
                children: [
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage("assets/images/epi.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Gracias por usar EPI Eventos",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: FlexColor.darkFlexOutlineVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
