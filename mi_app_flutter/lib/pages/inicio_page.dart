import 'package:firebase_auth/firebase_auth.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mi_app_flutter/pages/agregar_evento.dart';
import 'package:mi_app_flutter/pages/mio_eventos.dart';
import 'package:mi_app_flutter/pages/todos_evento.dart';
import 'package:mi_app_flutter/services/mi_servicio.dart';
import 'package:mi_app_flutter/widgets/decoracion_widget.dart';



class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  Future<void> cerrarSesion() async {
    await FirebaseAuth.instance.signOut(); //cierro del fire
    final google = GoogleSignIn();
    await google.signOut();//cierro del google
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlexColor.barossaDarkSecondaryVariant,
      appBar: AppBar(
        title: Text("Inicio"),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: FlexColor.purpleBrownDarkSecondary,
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage('assets/images/epi.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FutureBuilder(
                          future: MiServicio().currentUser(),
                          builder: (context, AsyncSnapshot<User?> snapshot) {
                            if (!snapshot.hasData ||
                                snapshot.connectionState == ConnectionState.waiting) {
                              return Text(
                                'Cargando usuario...',
                                style: TextStyle(color: Colors.white),
                              );
                            }
                            return Text(
                              snapshot.data!.email!,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          },
                        ),

                        SizedBox(height: 15),
                        Text(
                          "Gracias por usar Epi Eventos",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Inicio"),
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=> InicioPage()),
                );
              }
            ),
            ListTile(
              leading: Icon(Icons.my_library_add),
              title: Text("Agregar Evento"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AgregarEvento()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text("Listar Eventos"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TodosEvento()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.person_2_outlined),
              title: Text("Ver Tus Eventos"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MioEventos()),
                );
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text("Cerrar sesión", style: TextStyle(color: Colors.red)),
              onTap: () async => await cerrarSesion(),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            DecoracionWidget(
              titulo: "Para poder navegar ",
              subtitulo: "Utiliza nuestro menu a la derecha",
              imagen: "assets/images/navegar.png",
            ),
            DecoracionWidget(
              titulo: "Epi  eventos ofrece",
              subtitulo: "Facilidad y entendimiento",
              imagen: "assets/images/facil.png",
            ),
            DecoracionWidget(
              titulo: "Futuras Actualizaciones",
              subtitulo: "para ajustarnos a su necesidad",
              imagen: "assets/images/actualizando.png",
            ),

            SizedBox(height: 20),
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
          ],
        ),
      ),
    );
  }
}
