import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mi_app_flutter/pages/login_page.dart';
import 'package:mi_app_flutter/pages/inicio_page.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(), //detecta cambios de autenticacion  
      builder: (context, snapshot) {
        // ESPERAR CONEXION
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // PA DENTRO SI INICIO
        if (snapshot.hasData) {
          return InicioPage();
        }

        // PA JUERA SI NO SE INICIO
        return PaginaLogin();
      },
    );
  }
}
