import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_widgets/widgets/numberbutton_widget.dart';

class NumbergeneratorgamePage extends StatefulWidget {
  const NumbergeneratorgamePage({super.key});

  @override
  State<NumbergeneratorgamePage> createState() => _NumbergeneratorgamePageState();
}

class _NumbergeneratorgamePageState extends State<NumbergeneratorgamePage> {
  final Random _random = Random();

  int firstNumber = 0;
  int secondNumber = 0;
  final List<dynamic> generatedHistory = [];

  int correctCount = 0;
  int incorrectCount = 0;
  int attemptCount = 0;
  final int maxAttempts = 10;

  String statusText = "Select the higher value card";
  String gameResult = "";

  @override
  void initState() {
    super.initState();
    _generateNumbers();
  }

  // Generate two different random numbers from 1 to 100
  void _generateNumbers() {
    setState(() {
      firstNumber = _random.nextInt(100) + 1;
      secondNumber = _random.nextInt(100) + 1;

      while (firstNumber == secondNumber) {
        secondNumber = _random.nextInt(100) + 1;
      }

      generatedHistory.add({
        'first': firstNumber,
        'second': secondNumber,
      });
    });
  }

  // Check if the chosen number is higher and update score
  void _onNumberSelected(int selectedNumber, int otherNumber) {
    if (attemptCount >= maxAttempts) return;

    setState(() {
      attemptCount++;

      if (selectedNumber > otherNumber) {
        correctCount++;
        statusText = "Right pick: $selectedNumber > $otherNumber";
      } else {
        incorrectCount++;
        statusText = "Wrong pick: $selectedNumber < $otherNumber";
      }

      if (attemptCount == maxAttempts) {
        gameResult = correctCount > incorrectCount ? "You Won!" : "You Lose!";
      } else {
        _generateNumbers();
      }
    });
  }

  // Reset all game values for a new round
  void _restartGame() {
    setState(() {
      correctCount = 0;
      incorrectCount = 0;
      attemptCount = 0;
      statusText = "Select the higher value card";
      gameResult = "";
      generatedHistory.clear();
      _generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade50,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade900,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "NUMBER GENERATOR",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.0,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                const SizedBox(height: 8),
                Text(
                  "ATTEMPT $attemptCount OF $maxAttempts",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.8,
                    color: Colors.grey.shade800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "1 TO 100 · NO EQUAL PAIR",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.4,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Text(
                    statusText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade900,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                NumberButtonWidget(
                  label: "A",
                  number: firstNumber,
                  onPressed: attemptCount >= maxAttempts
                      ? null
                      : () => _onNumberSelected(firstNumber, secondNumber),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    "VS",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),
                NumberButtonWidget(
                  label: "B",
                  number: secondNumber,
                  onPressed: attemptCount >= maxAttempts
                      ? null
                      : () => _onNumberSelected(secondNumber, firstNumber),
                ),
              ],
            ),
            Column(
              children: [
                if (gameResult.isNotEmpty) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: gameResult == "You Won!"
                            ? Colors.green
                            : Colors.red,
                        width: 1.8,
                      ),
                    ),
                    child: Text(
                      gameResult.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                        color: gameResult == "You Won!"
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                  ),
                ],
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade900, width: 1.6),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "RESULT",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2.0,
                          color: Colors.grey.shade900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Divider(color: Colors.grey.shade300, height: 1),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Text(
                                "Correct : $correctCount",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Text(
                                "Incorrect : $incorrectCount",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (gameResult.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _restartGame,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade900,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "PLAY AGAIN",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.8,
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
              ],
            ),
          ],
        ),
      ),
    );
  }
}