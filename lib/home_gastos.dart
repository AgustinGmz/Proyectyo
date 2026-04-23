import 'package:flutter/material.dart';
import 'dart:math';
import 'models/gasto.dart';

class HomeGastos extends StatefulWidget {
  const HomeGastos({super.key});

  @override
  State<HomeGastos> createState() => _HomeGastosState();
}

class _HomeGastosState extends State<HomeGastos> {
  final List<Gasto> gastos = [];

  final tituloCtrl = TextEditingController();
  final montoCtrl = TextEditingController();

  String categoriaSeleccionada = "Comida";

  final List<String> categorias = [
    "Comida",
    "Transporte",
    "Ocio",
    "Otros"
  ];

  void agregarGasto() {
    if (tituloCtrl.text.isEmpty || montoCtrl.text.isEmpty) return;

    setState(() {
      gastos.add(
        Gasto(
          id: Random().nextDouble().toString(),
          titulo: tituloCtrl.text,
          monto: double.parse(montoCtrl.text),
          categoria: categoriaSeleccionada,
          fecha: DateTime.now(),
        ),
      );
    });

    tituloCtrl.clear();
    montoCtrl.clear();
  }

  void eliminar(String id) {
    setState(() {
      gastos.removeWhere((g) => g.id == id);
    });
  }

  double get total => gastos.fold(0, (sum, g) => sum + g.monto);

  void abrirFormulario() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Nuevo gasto"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tituloCtrl,
              decoration: const InputDecoration(labelText: "Título"),
            ),
            TextField(
              controller: montoCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Monto"),
            ),
            DropdownButton<String>(
              value: categoriaSeleccionada,
              items: categorias
                  .map((c) => DropdownMenuItem(
                        value: c,
                        child: Text(c),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  categoriaSeleccionada = value!;
                });
              },
            )
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              agregarGasto();
              Navigator.pop(context);
            },
            child: const Text("Agregar"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("💰 Mis Gastos"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: abrirFormulario,
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.lightBlueAccent],
              ),
            ),
            child: Text(
              "Total: \$${total.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: gastos.isEmpty
                ? const Center(child: Text("No hay gastos"))
                : ListView.builder(
                    itemCount: gastos.length,
                    itemBuilder: (ctx, i) {
                      final g = gastos[i];
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(g.categoria[0]),
                          ),
                          title: Text(g.titulo),
                          subtitle: Text(
                              "${g.categoria} • ${g.fecha.day}/${g.fecha.month}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("\$${g.monto}"),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => eliminar(g.id),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}