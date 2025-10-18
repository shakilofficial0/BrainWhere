import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'Controllers/GameController.dart';
import 'View/Appbar.dart';
import 'View/InfoDialogue.dart';
import 'View/MainContainer.dart';

void main() {
  runApp(const BrainWhereApp());
}

class BrainWhereApp extends StatelessWidget {
  const BrainWhereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brain Where?',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF667eea),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameController _gameController;

  @override
  void initState() {
    super.initState();
    _gameController = GameController();
    _gameController.addListener(_onGameStateChanged);
  }

  @override
  void dispose() {
    _gameController.removeListener(_onGameStateChanged);
    _gameController.dispose();
    super.dispose();
  }

  void _onGameStateChanged() {
    setState(() {});
    
    // Show game over dialog if game is finished
    if (_gameController.isGameOver) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showGameOverDialog();
      });
    }
  }

  void _showGameOverDialog() {
    // Add haptic feedback
    HapticFeedback.mediumImpact();
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => InfoDialogue(
        finalScore: _gameController.score,
        maxScore: _gameController.maxScore,
        isNewRecord: _gameController.isNewRecord,
        onPlayAgain: () {
          _gameController.resetGame();
        },
      ),
    );
  }

  void _onChoice(String choice) {
    // Add haptic feedback for user interaction
    HapticFeedback.lightImpact();
    _gameController.makeChoice(choice);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        score: _gameController.score,
        livesWidgets: _gameController.getLivesWidgets(),
      ),
      body: MainContainer(
        currentNumber: _gameController.currentNumber,
        highNumber: _gameController.highNumber,
        lowNumber: _gameController.lowNumber,
        isNumberGreen: _gameController.isNumberGreen,
        onChoice: _onChoice,
      ),
    );
  }
}
