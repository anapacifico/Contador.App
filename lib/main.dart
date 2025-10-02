import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget build(BuildContext context) {
    return const MaterialApp(home: const HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void decrement() {
    print('Decrement');
  }

    void increment() {
    print('increment');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAFFC7),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         const Text(
            'Pode entrar',
            style: TextStyle(
              fontSize: 30,
              color: Color.fromARGB(255, 51, 35, 20),
              fontWeight: FontWeight.w500,
              // letterSpacing: 4, // espaçamento
            ),
          ),
         const Text(
            '0',
            style: TextStyle(
              fontSize: 50,
              color: Color.fromARGB(255, 51, 35, 20),
            ),
          ),
         
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
              onPressed: decrement,
              style: TextButton.styleFrom(
                backgroundColor: Color(0xffD4D994),
                 fixedSize: const Size(100, 50),
                 foregroundColor: Color.fromARGB(255, 254, 255, 209),
                 shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                 )
                 ),

              child: Text("Saiu", 
              style: TextStyle(
              color: Color(0xFF5E6623), 
              fontSize: 16,


              ),
              ),
              ),
                
              TextButton(onPressed: decrement,
              style: TextButton.styleFrom(
              backgroundColor: Color(0xFffFD1D5),
              fixedSize: const Size(100, 50),
              foregroundColor: Color.fromARGB(255, 255, 237, 248)
              ),
              child: Text("Entrou",
              style: TextStyle(
              color: Color(0xFFFA6989), 
              fontSize: 16,))),
                
            ],
          ),
        ],
      ),
    );
  }
}
