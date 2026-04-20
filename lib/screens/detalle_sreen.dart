import 'package:flutter/material.dart';
import '../models/gasto.dart';

class DetalleScreen extends StatelessWidget {
  final Gasto gasto;

  const DetalleScreen({required this.gasto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalle")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(gasto.nombre,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text(gasto.categoria),
                    SizedBox(height: 10),
                    Text("S/ ${gasto.monto}",
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.red)),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: Icon(Icons.description),
                title: Text(
                  gasto.descripcion.isEmpty
                      ? "Sin descripcion"
                      : gasto.descripcion,
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.access_time),
                title: Text("${gasto.fechaRegistro}"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}