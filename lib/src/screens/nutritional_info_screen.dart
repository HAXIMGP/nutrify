import 'package:flutter/material.dart';

class NutritionalInfoScreen extends StatelessWidget {
  const NutritionalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Fondo suave
      appBar: AppBar(
        title: const Text("Información Nutricional"),
        backgroundColor: Colors.green, // Color temático de salud
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SECCIÓN 1: Título o Fecha
            const Text(
              "Resumen de Hoy",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // SECCIÓN 2: Tarjeta de Calorías y Macros
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Círculo de Calorías (Simulado)
                  const Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 100,
                        height: 100,
                        child: CircularProgressIndicator(
                          value: 0.7, // 70% completado
                          strokeWidth: 10,
                          backgroundColor: Color(0xFFE0E0E0),
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                        ),
                      ),
                      Column(
                        children: [
                          Text("1500", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                          Text("Kcal", style: TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Fila de Macros (Proteínas, Carbos, Grasas)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildMacroItem("Proteína", "120g", Colors.blue),
                      _buildMacroItem("Carbos", "180g", Colors.green),
                      _buildMacroItem("Grasas", "50g", Colors.red),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // SECCIÓN 3: Lista de Comidas
            const Text(
              "Tus Comidas",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Lista de ejemplos
            _buildMealCard("Desayuno", "Avena con manzana", "400 Kcal"),
            _buildMealCard("Almuerzo", "Pechuga de pollo y arroz", "600 Kcal"),
            _buildMealCard("Cena", "Ensalada césar", "350 Kcal"),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para los Macros
  Widget _buildMacroItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  // Widget auxiliar para las Tarjetas de Comida
  Widget _buildMealCard(String mealName, String description, String calories) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.restaurant_menu, color: Colors.green),
        ),
        title: Text(mealName, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: Text(calories, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
      ),
    );
  }
}