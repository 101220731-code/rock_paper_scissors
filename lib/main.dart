import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const RockPaperScissorsApp());
}

class RockPaperScissorsApp extends StatelessWidget {
  const RockPaperScissorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RockPaperScissorsGame(),
    );
  }
}

class RockPaperScissorsGame extends StatefulWidget {
  const RockPaperScissorsGame({super.key});

  @override
  State<RockPaperScissorsGame> createState() => _RockPaperScissorsGameState();
}

class _RockPaperScissorsGameState extends State<RockPaperScissorsGame> {
  String playerChoice = '❔';
  String computerChoice = '❔';
  int playerScore = 0;
  int computerScore = 0;
  String resultMessage = 'Make your move!';

  final Map<String, String> emojiMap = {
    'rock': '🪨',
    'paper': '📄',
    'scissors': '✂️',
  };

  final List<String> choices = ['rock', 'paper', 'scissors'];

  void _play(String playerMove) {
    final random = Random();
    final computerMove = choices[random.nextInt(choices.length)];

    setState(() {
      playerChoice = emojiMap[playerMove]!;
      computerChoice = emojiMap[computerMove]!;

      // Determine winner
      if (playerMove == computerMove) {
        resultMessage = "It's a tie!";
      } else if ((playerMove == 'rock' && computerMove == 'scissors') ||
          (playerMove == 'paper' && computerMove == 'rock') ||
          (playerMove == 'scissors' && computerMove == 'paper')) {
        playerScore++;
        resultMessage = 'You win!';
      } else {
        computerScore++;
        resultMessage = 'You lose!';
      }
    });
  }

  void _reset() {
    setState(() {
      playerChoice = '❔';
      computerChoice = '❔';
      playerScore = 0;
      computerScore = 0;
      resultMessage = 'Make your move!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rock Paper Scissors'),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Display Choices
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Text(
                      'Player',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(playerChoice, style: const TextStyle(fontSize: 50)),
                    Text('Score: $playerScore'),
                  ],
                ),
                Column(
                  children: [
                    const Text(
                      'Computer',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(computerChoice, style: const TextStyle(fontSize: 50)),
                    Text('Score: $computerScore'),
                  ],
                ),
              ],
            ),

            // Result message
            Text(
              resultMessage,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  imagePath: 'assets/images/rock.png',
                  label: 'Rock',
                  onPressed: () => _play('rock'),
                ),
                _buildActionButton(
                  imagePath: 'assets/images/paper.png',
                  label: 'Paper',
                  onPressed: () => _play('paper'),
                ),
                _buildActionButton(
                  imagePath: 'assets/images/scissors.png',
                  label: 'Scissors',
                  onPressed: () => _play('scissors'),
                ),
              ],
            ),

            // Reset Button
            ElevatedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String imagePath,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(50),
          child: ClipOval(
            child: Image.asset(
              imagePath,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 16)),
      ],
    );
  }
}
