import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MiServicio {
  //mostrar usuario 
  Future<User?> currentUser() async{
    return FirebaseAuth.instance.currentUser;
  }

//con este  llamo a mi coleccion categorias en el firestore
  Future<QuerySnapshot> categorias()async{
    return FirebaseFirestore.instance.collection('Categorías').get(); // por el fuutre  solo1  vez
  }

 
//con esto llamo a mis eventos filtrados por autor
  Stream<QuerySnapshot> eventosPorAutor(String email) {
  return FirebaseFirestore.instance.collection('Eventos').where('Autor', isEqualTo: email).snapshots();
  }

// con esto llamo a mis eventos filtrados por categoria
  Stream<QuerySnapshot> eventosPorCategoria(String categoria) {
  return FirebaseFirestore.instance.collection('Eventos').where('Categoria', isEqualTo: categoria).snapshots();
  }







    //agregar Evento
  Future<void> agregarEvento(
    String titulo,  //parametros
    String categoria,
    String lugar,
    DateTime fecha,
  )async {
    final user = FirebaseAuth.instance.currentUser;
    return FirebaseFirestore.instance.collection('Eventos').doc().set({
      'Titulo': titulo,
      'Autor': user!.email,
      'Categoria': categoria,
      'Lugar': lugar,
      'Fecha': Timestamp.fromDate(fecha),
    });
  }

  //borrar evento
  Future<void> borrarEvento(String id) {
    return FirebaseFirestore.instance.collection('Eventos').doc(id).delete();
  }


}