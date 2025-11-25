import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:mi_app_flutter/services/mi_servicio.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:intl/intl.dart';

class AgregarEvento extends StatefulWidget {
  const AgregarEvento({super.key});

  @override
  State<AgregarEvento> createState() => _AgregarEventoState();
}

class _AgregarEventoState extends State<AgregarEvento> {
  final formKey = GlobalKey<FormState>(); //mi llavecita que valida

  TextEditingController tituloCtrl = TextEditingController(); //sacar la info
  TextEditingController lugarCtrl = TextEditingController();
  TextEditingController fechaCtrl = TextEditingController();

  String? miCategoria; //gurdar ek dato
  DateTime? fechaEscogida; // guardar la fecha





  String formatearFecha(DateTime fecha) {
    return DateFormat("dd/MM/yyyy HH:mm").format(fecha);
  }




  

  Future<void> paralasfechas(BuildContext context) async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2040),
    );

    if (fecha != null) {
      TimeOfDay? guarddLaHora = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (guarddLaHora != null) {
      fechaEscogida = DateTime(fecha.year, fecha.month, fecha.day, guarddLaHora.hour, guarddLaHora.minute);
      //mostrar la fecha
      fechaCtrl.text = formatearFecha(fechaEscogida!);
      setState(() {}); 
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlexColor.blumineBlueLightPrimaryContainer,
      appBar: AppBar(
        title: Text("Agregar Evento"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              // textform para el titulooo
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: FlexColor.barossaDarkPrimaryVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextFormField(
                  controller: tituloCtrl,
                  decoration: InputDecoration(
                    labelText: 'Título',
                    border: InputBorder.none,
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Indique el título';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 50),

              // categoriaaa
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: FlexColor.barossaDarkPrimaryVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FutureBuilder(
                  future: MiServicio().categorias(),
                  builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                    if (!snapshot.hasData ||
                        snapshot.connectionState == ConnectionState.waiting) {
                      return Padding(
                        padding: EdgeInsets.all(12),
                        child: Text('Cargando categorías...'),
                      );
                    }

                    var categorias = snapshot.data!.docs; // variavlle con mis datos(documentos)

                    return DropdownButtonFormField(
                      value: miCategoria,
                      decoration: InputDecoration(
                        labelText: 'Categoría',
                        border: InputBorder.none,
                      ),
                      items: categorias.map((categoria) { //transforma los documentos  a item del menu
                        return DropdownMenuItem(
                          value: categoria['Categoria'].toString(), // MI DATO  , el categoria lo uso para refirirme a al info y entre parentesis ocupo el campo que quiero 
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/images/${categoria['Imagen']}",
                                width: 35,
                                height: 35,
                                fit: BoxFit.cover,
                              ),
                              SizedBox(width: 10),
                              Text(categoria['Categoria']),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (valor) { // el valor que elija el usuario 
                        setState(() {
                          miCategoria = valor;
                        });
                      },
                      validator: (valor) {
                        if (valor == null) {
                          return 'Indique la categoría';
                        }
                        return null;
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 50),

              // lugaaaar
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: FlexColor.barossaDarkPrimaryVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextFormField(
                  controller: lugarCtrl,
                  decoration: InputDecoration(
                    labelText: 'Lugar',
                    border: InputBorder.none,
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Indique el lugar';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 50),

              // FECHA Y HORA
              TextFormField(
              readOnly: true,
              controller: fechaCtrl,
              decoration: InputDecoration(
                labelText: 'Fecha y Hora',
              ),
              onTap: () => paralasfechas(context), 
              validator: (_) {
                if (fechaEscogida == null) {
                  return "Seleccione fecha y hora";
                }
                return null;
              },
            ),

              // botoncito
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  child: Text("Guardar Evento"),
                  onPressed: () async {
                    if (formKey.currentState!.validate()) { // si los validadores estan correcrctos
                      await MiServicio().agregarEvento(
                        tituloCtrl.text.trim(),
                        miCategoria!,
                        lugarCtrl.text.trim(),
                        fechaEscogida!,
                      );
                      Navigator.pop(context);
                    }
                  },
                ),
              ),
              SizedBox(height: 40),

              // epi
              Column(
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
            ],
          ),
        ),
      ),
    );
  }
}
