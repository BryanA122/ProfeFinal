import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';

class PaginaLogin extends StatefulWidget {
  const PaginaLogin({super.key});

  @override
  State<PaginaLogin> createState() => _PaginaLoginState();
}

class _PaginaLoginState extends State<PaginaLogin> {
  final FirebaseAuth _auth = FirebaseAuth.instance; //acceser al firebase autenticador
  final GoogleSignIn _googleSignIn = GoogleSignIn();//ventana

  Future<void> iniciarSesionConGoogle() async {
    final cuentaGoogle = await _googleSignIn.signIn(); // muestro
    if (cuentaGoogle == null) return;

    final authGoogle = await cuentaGoogle.authentication; //verifico

    final credencial = GoogleAuthProvider.credential( //creo y agarro para el auth
      accessToken: authGoogle.accessToken,
      idToken: authGoogle.idToken,
    );

    await _auth.signInWithCredential(credencial);// crea o reconoce 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Agendador de eventos Epi Feliz"),
        leading: Icon(Icons.cake_outlined),
        backgroundColor: FlexColor.deepPurpleLightPrimary,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Padding(
              padding: EdgeInsets.only(bottom: 25),
              child: Text(
                "Tu app favorita de eventos",
                style: TextStyle(
                  fontSize: 22,
                  color: FlexColor.deepPurpleLightSecondary,
                ),
              ),
            ),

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

            SizedBox(height: 30),

            Text(
              "Bienvenido usuario",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: FlexColor.deepPurpleLightPrimaryVariant,
              ),
            ),

            SizedBox(height: 15),

            ElevatedButton.icon(
              icon: Icon(Icons.login),
              label: Text("Iniciar sesión con Google"),
              onPressed: iniciarSesionConGoogle, //IMPORTANTE
              style: ElevatedButton.styleFrom(
                backgroundColor: FlexColor.deepPurpleLightPrimary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            SizedBox(height: 30),
            //mis cajitas
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: FlexColor.deepPurpleLightPrimary,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(2, 2),
                        ),
                      ],
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Funcionalidades",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: FlexColor.deepPurpleLightSecondary,
                          ),
                        ),
                        SizedBox(height: 5),
                        Icon(Icons.event,
                            color: FlexColor.deepPurpleLightSecondary, size: 30),
                        SizedBox(height: 5),
                        Text("Crea eventos", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: FlexColor.deepPurpleLightPrimary,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(2, 2),
                        ),
                      ],
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Organización",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: FlexColor.deepPurpleLightSecondary,
                          ),
                        ),
                        SizedBox(height: 5),
                        Icon(Icons.category,
                            color: FlexColor.deepPurpleLightSecondary, size: 30),
                        SizedBox(height: 5),
                        Text("por categoría", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: FlexColor.deepPurpleLightPrimary,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(2, 2),
                        ),
                      ],
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Detalle",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: FlexColor.deepPurpleLightSecondary,
                          ),
                        ),
                        SizedBox(height: 5),
                        Icon(Icons.book_rounded,
                            color: FlexColor.deepPurpleLightSecondary, size: 30),
                        SizedBox(height: 5),
                        Text("no se escapan datos", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),

              ],
            ),

          ],
        ),
      ),
    );
  }
}
