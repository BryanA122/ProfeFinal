import 'package:flutter/material.dart';

class DecoracionWidget extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final String imagen;

  const DecoracionWidget({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.imagen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      margin:  EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(imagen),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black45,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                titulo,
                style:  TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                subtitulo,
                style:  TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
