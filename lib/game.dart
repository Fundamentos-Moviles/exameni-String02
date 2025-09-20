import 'package:flutter/material.dart';
import 'dart:math';

class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {

  static const int rows = 6;
  static const int cols = 6;
  static int cas = 33;
  static int limitBombs = 3;
  static int lives = 2;
  static bool gameOverTxt = false;
  late bool gameOver;

  late List<List<bool>> bombsGrid; // true = bomba, false = seguro
  late List<List<bool>> tapped; // true = tocado, false = no tocado
  final random = Random();


  @override
  void initState(){
    super.initState();
    _resetGame();
  }

  void _resetGame() {
    setState(() {

      bombsGrid = List.generate(rows, (_) => List.generate(cols, (_) => false));
      tapped = List.generate(rows, (_) => List.generate(cols, (_) => false));

      limitBombs = 3;
      lives = 2;
      gameOverTxt = false;
      gameOver = false;

      int bombsPlaced = 0;
      while (bombsPlaced < limitBombs) {
        int r = random.nextInt(rows);
        int c = random.nextInt(cols);
        if (!bombsGrid[r][c]) {
          bombsGrid[r][c] = true;
          bombsPlaced++;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Buscaminas: David Alejandro Cadena Cedillo"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetGame,
          ),
        ],
      ),

      body: Column(

        children: [

          Container(
            height: 150,
            color: Colors.white,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  "Bombas restantes: $limitBombs     Vidas: $lives",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
                ),

                if (gameOverTxt)
                  gameOver
                      ? const Text(
                    "¡Game Over!",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red),
                  )
                      : const Text(
                    "¡You Win!",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
              ],

            ),

          ),


          Expanded(
              child: Column(

                children: List.generate(6, (rowIndex) {
                  return Expanded(
                    child: Row(
                      children: List.generate(6, (colIndex) {
                        return Expanded(

                          child: InkWell(

                            onTap: () {

                              setState(() {
                                tapped[rowIndex][colIndex] = true;

                                if (bombsGrid[rowIndex][colIndex]) {

                                  limitBombs--;
                                  lives--;

                                  if (lives == 0 && gameOverTxt == false) {
                                    gameOverTxt = true;
                                    gameOver = true;
                                  }

                                }else{

                                  cas--;

                                  if (cas == 0 && gameOverTxt == false) {
                                    gameOverTxt = true;
                                    gameOver = false;
                                  }

                                }

                              });

                            },

                            child: Container(

                                decoration: BoxDecoration(

                                    borderRadius: BorderRadius.circular(5),
                                    color: tapped[rowIndex][colIndex] ? (bombsGrid[rowIndex][colIndex] ? Colors.red : Colors.green) : Colors.grey

                                ),

                                margin: const EdgeInsets.all(1)

                            ),

                          ),

                        );
                      }),
                    ),
                  );
                }),

              )

          )

        ]

      ),
    );
  }
}
