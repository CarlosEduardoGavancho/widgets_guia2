import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Columna con Decoración')),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildDecoratedImage(1), // Imagen 1 decorada
            _buildDecoratedImage(2), // Imagen 2 decorada
            _buildDecoratedImage(3), // Imagen 3 decorada
          ],
        ),
      ),
    );
  }

  // Función basada en el ejemplo de la página 3 del PDF
  Widget _buildDecoratedImage(int imageIndex) => Expanded(
        child: Container(
          // Aplicación de la decoración solicitada [cite: 193]
          decoration: BoxDecoration(
            // Borde de 10px en color gris oscuro [cite: 194]
            border: Border.all(width: 10, color: Colors.black38),
            // Radio circular de 8 para las esquinas [cite: 195]
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          // Margen externo de 4px para separar las imágenes 
          margin: const EdgeInsets.all(4),
          child: Image.asset(
            'images/pic$imageIndex.jpg',
            fit: BoxFit.cover, // Asegura que la imagen llene el contenedor decorado
          ),
        ),
      );
}