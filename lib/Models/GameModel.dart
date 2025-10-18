import 'dart:math';

class GameModel {
  int _score = 0;
  int _lives = 3;
  int _maxScore = 0;
  int _currentNumber = 0;
  int _highNumber = 0;
  int _lowNumber = 0;
  bool _isNumberGreen = true;
  String _correctAnswer = '';
  final Random _random = Random();

  // Getters
  int get score => _score;
  int get lives => _lives;
  int get maxScore => _maxScore;
  int get currentNumber => _currentNumber;
  int get highNumber => _highNumber;
  int get lowNumber => _lowNumber;
  bool get isNumberGreen => _isNumberGreen;
  String get correctAnswer => _correctAnswer;
  bool get isGameOver => _lives <= 0;
  bool get isNewRecord => _score > _maxScore;

  // Initialize new round
  void generateNewRound() {
    // Generate random number between 1000-999999
    _currentNumber = _random.nextInt(999000) + 1000;
    
    // Generate high and low numbers based on current number
    _highNumber = _currentNumber + _random.nextInt(50000) + 1000; // Higher than current
    _lowNumber = _currentNumber - _random.nextInt(50000) - 1000; // Lower than current
    
    // Ensure low number is positive
    if (_lowNumber < 100) {
      _lowNumber = _random.nextInt(900) + 100;
    }
    
    // Randomly decide if number should be green (high) or red (low)
    _isNumberGreen = _random.nextBool();
    _correctAnswer = _isNumberGreen ? 'HIGH' : 'LOW';
  }

  // Process user's choice
  bool processChoice(String userChoice) {
    bool isCorrect = userChoice == _correctAnswer;
    
    if (isCorrect) {
      _score++;
    } else {
      _lives--;
    }
    
    return isCorrect;
  }

  // Reset game
  void resetGame() {
    // Update max score if current score is higher
    if (_score > _maxScore) {
      _maxScore = _score;
    }
    
    _score = 0;
    _lives = 3;
    generateNewRound();
  }

  // Constructor
  GameModel() {
    generateNewRound();
  }
}