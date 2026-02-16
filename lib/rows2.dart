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
          title: const Text('Ejemplo MainAxisSize.min'),
          backgroundColor: Colors.green,
        ),
        body: Center(
          // El contenedor ayuda a visualizar que el Row no ocupa todo el ancho
          child: Container(
            padding: const EdgeInsets.all(10),
            color: Colors.grey[300],
            child: Row(
              mainAxisSize: MainAxisSize.min, // 
              children: [
                Icon(Icons.star, color: Colors.green[500]), // 
                Icon(Icons.star, color: Colors.green[500]), // 
                Icon(Icons.star, color: Colors.green[500]), // 
                const Icon(Icons.star, color: Colors.black), // 
                const Icon(Icons.star, color: Colors.black), // 
              ],
            ),
          ),
        ),
      ),
    );
  }
}