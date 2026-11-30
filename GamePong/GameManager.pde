
/*
-Manages the overall state of the pong game
-Handles transitions between menu, gameplay, and gameover
-Coordinates the ball, paddles and scoring system
-Handles restarting the game after a match ends
*/

class GameManager{
  String gameState;
  String difficulty;
  Ball ball;
  Paddle player;
  AI_Paddle computer;
  ScoreManager score;
  GameManager(){
    gameState = "menu";
    difficulty = "easy";
    score = new ScoreManager(); 
  }

  //starts a new game and resets the scores
  void startGame(String level){
    difficulty = level;
    score.reset();
    ball = new Ball();
    player = new Paddle(30, height/2 - 45, 7);
    if (difficulty.equals("easy")) {
      computer = new AI_Paddle(width - 45, height/2 - 45, 3);
    }
    else{
      computer = new AI_Paddle(width - 45, height/2 - 45, 6);
    }
    gameState = "playing";
  }

  //updates the game while playing
  void update(){
    if (gameState.equals("playing")) {
      ball.update();
      computer.update(ball.y);
      ball.check_paddle_collision(player);
      ball.check_paddle_collision(computer);
      if (ball.passed_left_edge()){
        computerScores();
        ball.reset(); 
      }
      else if (ball.passed_right_edge()){
        playerScores();
        ball.reset();
      }
      checkWinner();
    }
  }

  //adds a point to player
  void playerScores(){
    score.pointForPlayer();
    checkWinner();
  }

  //adds a point to computer
  void computerScores(){
    score.pointForAI();
    checkWinner();
  }

  //checks if someone has won
  void checkWinner(){
    if (score.isGameOver()){
      gameState = "gameover" ;
    }
  }

  //restart game
  void restartGame() {
    startGame(difficulty);
  }

  //return to main menu
  void returnToMenu(){
    gameState = "menu";
  }

  //displays the current score
  void displayScore(){
    score.display();
  }

  //displays the ball and paddles
  void display(){
    player.display();
    computer.display();
    ball.display();
    displayScore();
  }
}
