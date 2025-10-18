import 'package:flutter/material.dart';

import '../Models/GameModel.dart';

class GameController extends ChangeNotifier {
  late GameModel _gameModel;

  GameController() {
    _gameModel = GameModel();
  }

  // Getters to expose model data
  int get score => _gameModel.score;
  int get lives => _gameModel.lives;
  int get maxScore => _gameModel.maxScore;
  int get currentNumber => _gameModel.currentNumber;
  int get highNumber => _gameModel.highNumber;
  int get lowNumber => _gameModel.lowNumber;
  bool get isNumberGreen => _gameModel.isNumberGreen;
  bool get isGameOver => _gameModel.isGameOver;
  bool get isNewRecord => _gameModel.isNewRecord;

  // Handle user choice
  void makeChoice(String choice) {
    _gameModel.processChoice(choice);
    
    if (!_gameModel.isGameOver) {
      // Generate new round if game is still active
      _gameModel.generateNewRound();
    }
    
    notifyListeners();
  }

  // Reset the game
  void resetGame() {
    _gameModel.resetGame();
    notifyListeners();
  }

  // Get lives as list for UI display
  List<Widget> getLivesWidgets() {
    return List.generate(3, (index) {
      return Icon(
        index < _gameModel.lives ? Icons.favorite : Icons.favorite_border,
        color: index < _gameModel.lives ? Colors.red : Colors.grey,
        size: 20,
      );
    });
  }
}