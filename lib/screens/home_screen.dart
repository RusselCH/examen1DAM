import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/gastos_viewmodel.dart';
import 'registro_screen.dart';
import 'detalle_sreen.dart';

class HomeScreen extends StatelessWidget {
  final categorias = [
    "Alimentacion",
    "Transporte",
    "Entretenimiento",
    "Salud",
    "Otros"
  ];

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<GastosViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Resumen de Gastos")),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => RegistroScreen()),
          );
        },
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // TARJETA TOTAL
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.purpleAccent],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text("TOTAL",
                      style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 10),
                  Text(
                    "S/ ${vm.totalGeneral.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),

            // CATEGORIAS
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: categorias.map((c) {
                  return Container(
                    width: 140,
                    margin: EdgeInsets.only(right: 10),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 5)
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(c, style: TextStyle(fontSize: 12)),
                        SizedBox(height: 5),
                        Text(
                          "S/ ${vm.totalPorCategoria(c).toStringAsFixed(2)}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 10),

            // LISTA
            Expanded(
              child: vm.gastos.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.receipt_long,
                        size: 70, color: Colors.grey),
                    SizedBox(height: 10),
                    Text("No hay gastos aún"),
                  ],
                ),
              )
                  : ListView.builder(
                itemCount: vm.gastos.length,
                itemBuilder: (_, i) {
                  final g = vm.gastos[i];

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 3,
                    margin: EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.attach_money,
                            color: Colors.white),
                      ),
                      title: Text(g.nombre),
                      subtitle: Text(g.categoria),
                      trailing: Text(
                        "S/ ${g.monto}",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DetalleScreen(gasto: g),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}