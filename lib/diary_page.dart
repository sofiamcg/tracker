import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:tracker/star_display.dart';

class DiaryPage extends StatefulWidget {
  @override
  State<DiaryPage> createState() => _DiaryPageState();
}

class _DiaryPageState extends State<DiaryPage> {
  List items = [];
  String filtro = "Todo";

  @override
  void initState() {
    super.initState();
    cargar();
  }

  Future<void> cargar() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('items');
    if (data != null) {
      setState(() => items = jsonDecode(data));
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = filtro == "Todo"
        ? items
        : items.where((e) => e["tipo"] == filtro).toList();

    filtrados.sort(
      (a, b) =>
          DateTime.parse(b["fecha"]).compareTo(DateTime.parse(a["fecha"])),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Diario"),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) => setState(() => filtro = v),
            itemBuilder: (context) => [
              const PopupMenuItem(value: "Todo", child: Text("Todo")),
              const PopupMenuItem(value: "Libro", child: Text("Libros")),
              const PopupMenuItem(value: "Serie", child: Text("Series")),
              const PopupMenuItem(value: "Película", child: Text("Películas")),
            ],
          ),
        ],
      ),
      body: ListView(
        children: filtrados.map((e) {
          final fecha = DateTime.parse(e["fecha"]);
          final fechaStr = "${fecha.day}/${fecha.month}/${fecha.year}";
          return ListTile(
            title: Text(e["titulo"]),
            subtitle: Row(
              children: [
                StarDisplay(value: e["estrellas"].toDouble()),
                const SizedBox(width: 8),
                Text("${e["tipo"]} • $fechaStr"),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
