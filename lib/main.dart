import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Ejemplo de Stack'),
          backgroundColor: Colors.blueGrey,
        ),
        body: Center(
          child: _buildStack(), // Llamamos a la función del Stack
        ),
      ),
    );
  }

  // Implementación exacta del ejemplo del PDF
  Widget _buildStack() {
    return Stack(
      // Alinea el texto en una posición específica sobre la imagen
      alignment: const Alignment(0.6, 0.6), // 
      children: [
        // El primer widget es la base: un avatar circular con imagen
        const CircleAvatar(
          backgroundImage: AssetImage('images/pic1.jpg'), // [cite: 102]
          radius: 100, // [cite: 103]
        ),
        // El segundo widget se superpone a la base
        Container(
          decoration: const BoxDecoration(
            color: Colors.black45, // Fondo semitransparente [cite: 106]
          ),
          child: const Text(
            'Mia B', // [cite: 110]
            style: TextStyle(
              fontSize: 20, // [cite: 112]
              fontWeight: FontWeight.bold, // [cite: 113]
              color: Colors.white, // [cite: 114]
            ),
          ),
        ),
      ],
    ); // [cite: 119]
  }
}