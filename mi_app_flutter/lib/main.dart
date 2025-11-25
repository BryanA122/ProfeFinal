import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; //para cambiar el idioma
import 'package:firebase_core/firebase_core.dart';
import 'package:mi_app_flutter/pages/auth_wrapper.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';

//conexion
void main() async {
  WidgetsFlutterBinding.ensureInitialized(); //espera todo listo
  await Firebase.initializeApp();//core
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      // para cambiar a español flutter
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: [Locale('es')],

      theme: FlexThemeData.light(scheme: FlexScheme.aquaBlue),
      home: AuthWrapper(),
    );
  }
}
