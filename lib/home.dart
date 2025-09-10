import 'package:flutter/material.dart';
import 'dart:math';
import 'package:app89/constantes.dart' as cons;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final Random random = Random();

  
  final List<Color> coloresBase = [cons.azulito, cons.azulito3, cons.azulito2];


  List<Color> colores = List.generate(
      18, (index) => [cons.azulito, cons.azulito3, cons.azulito2][index % 3]);


  List<int> numeros = List.generate(18, (index) => index + 1);

  Color getColorAleatorio() {
    return coloresBase[random.nextInt(coloresBase.length)];
  }

  int getNumeroAleatorio() {
    return random.nextInt(35) + 1;
  }

  void cambiarTodaTabla() {
    List<int> nuevosNumeros = List.generate(18, (i) => i + 1);
    nuevosNumeros.shuffle(random); 

    for (int i = 0; i < 18; i++) {
      numeros[i] = nuevosNumeros[i];
      colores[i] = getColorAleatorio();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: List.generate(6, (fila) {
          return Expanded(
            child: Row(
              children: List.generate(3, (columna) {
                int index = fila * 3 + columna; // índice 0-17

                bool esClickableNumero = index < 3; // celdas 1,2,3
                bool esClickableColor = index == 6 || index == 8;

                bool esCeldaAleatoria = index == 7;

                bool esCeldaQuinta = index == 13;

                return Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        if (esClickableNumero) {

                          int targetIndex = 15 + index; // 16,17,18 -> 15,16,17
                          int tempNum = numeros[index];
                          numeros[index] = numeros[targetIndex];
                          numeros[targetIndex] = tempNum;
                        } else if (esCeldaAleatoria) {

                          colores[index] = getColorAleatorio();
                        } else if (esClickableColor) {

                          int index7 = 6;
                          int index9 = 8;
                          Color temp = colores[index7];
                          colores[index7] = colores[index9];
                          colores[index9] = temp;
                        } else if (esCeldaQuinta) {

                          cambiarTodaTabla();
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      color: colores[index],
                      child: Center(
                        child: Text(
                          '${numeros[index]}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          );
        }),
      ),
    );
  }
}







