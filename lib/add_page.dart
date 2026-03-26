import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'package:tracker/star_display.dart';

class AddPage extends StatefulWidget {
  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  String titulo = "";
  String tipo = "Libro";
  double estrellas = 3;
  DateTime fecha = DateTime.now();

  Future<void> guardar() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('items');
    List items = data != null ? jsonDecode(data) : [];

    items.add({
      "titulo": titulo,
      "tipo": tipo,
      "estrellas": estrellas.toInt(),
      "fecha": fecha.toIso8601String(),
    });

    prefs.setString('items', jsonEncode(items));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Añadir")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: "Título"),
              onChanged: (v) => titulo = v,
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ChoiceChip(
                  label: const Text("Libro"),
                  selected: tipo == "Libro",
                  onSelected: (_) => setState(() => tipo = "Libro"),
                ),
                ChoiceChip(
                  label: const Text("Serie"),
                  selected: tipo == "Serie",
                  onSelected: (_) => setState(() => tipo = "Serie"),
                ),
                ChoiceChip(
                  label: const Text("Película"),
                  selected: tipo == "Película",
                  onSelected: (_) => setState(() => tipo = "Película"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text("Estrellas: ${estrellas.toInt()} ⭐"),
            Slider(
              value: estrellas,
              min: 1,
              max: 5,
              divisions: 8,
              label: estrellas.toStringAsFixed(1),
              onChanged: (v) => setState(() => estrellas = v),
            ),

            StarDisplay(value: estrellas),

            const SizedBox(height: 20),

            Text("Fecha: ${fecha.toLocal().toString().split(' ')[0]}"),
            ElevatedButton(
              onPressed: () async {
                final f = await showDatePicker(
                  context: context,
                  initialDate: fecha,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (f != null) setState(() => fecha = f);
              },
              child: const Text("Elegir fecha"),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: () {
                if (titulo.isNotEmpty) {
                  guardar();
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text("Guardado")));
                }
              },
              child: const Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}
