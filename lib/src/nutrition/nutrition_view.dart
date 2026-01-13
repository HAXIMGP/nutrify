import 'package:flutter/material.dart';

class NutritionView extends StatelessWidget {
  const NutritionView({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos Scaffold para que sea una pantalla completa independiente
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Mi Plan Nutricional"),
        backgroundColor: Colors.green, // Color VITALGYM
        elevation: 0,
        // Agregamos un botón de "Atrás" automático por si lo integran luego
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Esto evita errores si lo pruebas solo
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // 1. Título de la sección
          const Text(
            "Resumen Diario",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // 2. Tarjeta de Calorías (Simulación visual)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.green.shade200),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _crearIndicador("Consumidas", "1250", Colors.orange),
                _crearIndicador("Objetivo", "2000", Colors.blue),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // 3. Lista de Comidas (Lo que pide la visualización)
          const Text(
            "Tus Comidas",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          _crearTarjetaComida("Desayuno", "Avena, Huevo, Café", "450 Kcal"),
          _crearTarjetaComida("Almuerzo", "Pollo, Arroz, Ensalada", "650 Kcal"),
          _crearTarjetaComida("Cena", "Yogurt Griego, Fruta", "150 Kcal"),
        ],
      ),
    );
  }

  // Widget auxiliar para no repetir código (Indicadores de números)
  Widget _crearIndicador(String titulo, String valor, Color color) {
    return Column(
      children: [
        Text(
          valor,
          style: TextStyle(
            fontSize: 28, 
            fontWeight: FontWeight.bold, 
            color: color
          ),
        ),
        Text(titulo, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  // Widget auxiliar para las tarjetas de comida
  Widget _crearTarjetaComida(String comida, String detalle, String calorias) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green,
          child: const Icon(Icons.restaurant, color: Colors.white),
        ),
        title: Text(comida, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(detalle),
        trailing: Text(calorias, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}