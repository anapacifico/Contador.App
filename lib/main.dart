import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false, // some com o debug
    home: HomePage());
  }
}

class HomePage extends StatefulWidget {
   const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override

  int count = 0; 

  void decrement() {
      setState(() {
         count--;
       print(count);
      });
  }

  void increment() {
    setState(() {
      count++;
      print(count);
    });
  }

  bool get isEmpty => count == 0;
  bool get isFull => count == 10; 

  @override
  Widget build(BuildContext context) {
    print("Build");
    return Scaffold(
      backgroundColor: const Color(0xffFAFFC7),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/fundo.tres.png'),
            fit:BoxFit.cover
            )
        ),
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [


          Text(
            isFull ? 'N° Excedido!' : ' Total de pessoas',
            style:TextStyle(
              fontSize: 50,
              color:isFull ?  Color.fromARGB(255, 26, 32, 9) :Colors.white,
              fontWeight: FontWeight.w700,
              // letterSpacing: 4, // espaçamento
              ),
            ),
          SizedBox(height:32),
            /* Caso eu queira afastar o texto do botão eu uso:
           entre o texto e a Row 
           SizedBox(heigght:32) */

          Padding(
            padding:const EdgeInsets.all(40),
            child: Text(
               count.toString(),
            style: TextStyle(
            fontSize: 75,
            color:isFull ?  Color.fromARGB(255, 26, 32, 9) :Colors.white,
            ),
          ),
        ),
        const SizedBox(height:32),
       
          /* outra opção para afastar o texto é colocar oo widget de texto dentro de um padding
          padding permite que vc dê um espaçamento entre widgets */

          // Padding(
          // padding:const EdgeInsets.all(32),
          // child: Text( 
          // '0',
          // style: TextStyle( 
          // fontSize:50,
          //      color: Color.fromARGB(255, 51, 35, 20),
          //   ),
          // ),
          // ),

          /* Caso eu queira afastar o texto do botão eu uso:
           entre o texto e a Row 
           SizedBox(heigght:32) */
            

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
              onPressed: isEmpty ? null : decrement,
              style: TextButton.styleFrom(
              backgroundColor: isEmpty ? const Color.fromARGB(255, 246, 255, 205).withOpacity(0.2) : Color(0xffD4D994),
              fixedSize: const Size(100, 50),
              foregroundColor: Color.fromARGB(255, 254, 255, 209),
              shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
                  ),
                ),

                child: Text(
                  "Saiu",
                  style: TextStyle(color: Color(0xFF5E6623), fontSize: 16),
                ),
              ),

              SizedBox(width: 22), // afasta os botões 
              TextButton(
                onPressed: isFull ? null : increment,
                style: TextButton.styleFrom(
                  backgroundColor: isFull ? const Color(0xFFFCDDE1).withOpacity(0.2) : Color(0xFffFD1D5),
                  fixedSize: const Size(100, 50),
                  foregroundColor: Color.fromARGB(255, 255, 237, 248),
                ),
                child: Text(
                  "Entrou",
                style: TextStyle(color: Color(0xFFFA6989), fontSize: 16),
                ),
              ), 
            ],
          ),
        ],
      ),
     ),
    );
  }
}
