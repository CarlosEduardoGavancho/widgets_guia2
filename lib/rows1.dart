import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Ejemplo de Row con Flex')),
        body: Center(
          child: Container(
            color: Colors.grey[200], // Fondo para ver mejor los espacios
            height: 300, // Definimos una altura para que el Row se vea bien
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center, // Alineación vertical al centro [cite: 31]
              children: [
                // Imagen 1: Ocupa 1 parte del espacio [cite: 33]
                Expanded(
                  child: Image.asset(
                    'images/pic1.jpg',
                    fit: BoxFit.cover, // Hace que la imagen llene su espacio uniformemente
                  ),
                ),
                // Imagen 2: Ocupa 2 partes del espacio (el doble que las otras) [cite: 38, 39]
                Expanded(
                  flex: 2, 
                  child: Image.asset(
                    'images/pic2.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                // Imagen 3: Ocupa 1 parte del espacio [cite: 40]
                Expanded(
                  child: Image.asset(
                    'images/pic3.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}