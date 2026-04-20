import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/gastos_viewmodel.dart';
import '../models/gasto.dart';

class RegistroScreen extends StatefulWidget {
  @override
  _RegistroScreenState createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final montoController = TextEditingController();
  final descripcionController = TextEditingController();

  String? categoria;

  final categorias = [
    "Alimentacion",
    "Transporte",
    "Entretenimiento",
    "Salud",
    "Otros"
  ];

  InputDecoration estilo(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<GastosViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text("Nuevo Gasto")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                controller: nombreController,
                decoration: estilo("Nombre"),
                validator: (value) {
                  if (value == null || value.length < 3) {
                    return "Minimo 3 caracteres";
                  }
                  return null;
                },
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: montoController,
                keyboardType: TextInputType.number,
                decoration: estilo("Monto"),
                validator: (value) {
                  final num = double.tryParse(value ?? '');
                  if (num == null || num <= 0) {
                    return "Monto invalido";
                  }
                  return null;
                },
              ),

              SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: categoria,
                items: categorias
                    .map((c) =>
                    DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) => setState(() => categoria = value),
                decoration: estilo("Categoria"),
                validator: (value) =>
                value == null ? "Seleccione una categoria" : null,
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: descripcionController,
                maxLength: 100,
                decoration: estilo("Descripcion"),
              ),

              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final gasto = Gasto(
                        nombre: nombreController.text,
                        monto: double.parse(montoController.text),
                        categoria: categoria!,
                        descripcion: descripcionController.text,
                      );

                      vm.agregarGasto(gasto);

                      Navigator.pop(context);
                    }
                  },
                  child: Text("Guardar"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}