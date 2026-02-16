import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejemplo de Widgets',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Alineación en Columna'),
          backgroundColor: Colors.blue,
        ),
        // Implementación del ejercicio del documento
        body: 
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
          children: [
            // Usamos Expanded para que cada imagen ocupe el mismo espacio vertical
            Expanded(
              child: Image.asset(
                'images/pic1.jpg',
                fit: BoxFit.cover, // Esto hace que la imagen llene el espacio sin deformarse
              ),
            ),
            Expanded(
              child: Image.asset(
                'images/pic2.jpg',
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Image.asset(
                'images/pic3.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ],
        )
      ),
    );
  }
}