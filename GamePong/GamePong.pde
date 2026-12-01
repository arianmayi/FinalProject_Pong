
//main sketch - runs the game
//connects all classes together
//initializes the game and runs the main draw loop
//handles keyboard and mouse input

import processing.sound.*;
SoundFile hitSound;
SoundFile backgroundMusic;
SoundFile scoreSound;

PImage gameBackground; //image while in game

GameManager game;
GameMenu menu;
boolean movingUp = false;
boolean movingDown = false;

void setup(){
  size(800, 600);
  game = new GameManager();
  gameBackground = loadImage("backGround_Gameplay.png");
  menu = new GameMenu();
  
  hitSound = new SoundFile(this, "sonar.mp3"); //paddle collision sound
  backgroundMusic = new SoundFile(this, "background_music.mp3"); //background music for game
  scoreSound = new SoundFile(this, "score.mp3"); //player score sound affect
  
  backgroundMusic.amp(0.04); //keep the background music low
  scoreSound.amp(0.6); //score sound is loud enough to hear while playing
}

void draw(){
  background(12, 17, 34);
  //display the GUI
  if (game.gameState.equals("menu")){
    menu.display();
    
  //gameplay tip to beat the "AI"
  fill(255,215,0);
  textAlign(CENTER);
  textSize(16);
  text("TIP: Hit the ball near the top or bottom of your paddle", width/2, 535);
  text("to change ball trajectory and outsmart the  AI!", width/2, 560);
  }
  else if(game.gameState.equals("playing")){
    image(gameBackground,0,0,width,height); //load game image
    
    //move the player paddle
    if (movingUp){
      game.player.move(-1);
    }
    if (movingDown){
      game.player.move(1);
    }
    //update and display the game
    game.update();
    game.display();
  }
  else if(game.gameState.equals("gameover")) {
    drawGameOver();
  }
}

// display the game over screen
void drawGameOver(){
  fill(255);
  textAlign(CENTER);
  textSize(40);
  text(game.score.getWinner(), width/2, 200);
  textSize(25);
  text("Player: " + game.score.getPlayerScore(), width/2, 300);
  text("Computer: " + game.score.getAIScore(), width /2, 340);
  textSize(20);
  text("Press R to Restart", width/2, 420);
  text("Press M for Menu", width/2, 460);
}

//handle keyboard input
void keyPressed(){
  if (keyCode == UP || key == 'w' || key == 'W'){
    movingUp = true;
  }
  if (keyCode == DOWN || key == 's' || key == 'S'){
    movingDown = true;
  }
  if (game.gameState.equals("gameover")){
    if (key == 'r' || key == 'R'){
      movingUp = false;
      movingDown = false;
      game.restartGame();
    }
  }
  if (key == 'm' || key == 'M'){
    movingUp = false;
    movingDown = false;
    game.returnToMenu();
    menu.reset();
  }
}

//handles when movement keys are released
void keyReleased(){
  if (keyCode == UP || key == 'w' || key == 'W'){
    movingUp = false;
  }
  if (keyCode == DOWN || key == 's' || key == 'S'){
    movingDown = false;
  }
}

//handles the mouse input
void mousePressed(){
  if (game.gameState.equals("menu")){
    if (menu.handleMouseClick(mouseX, mouseY)){
      movingUp = false;
      movingDown = false;
      if (menu.getDifficulty() == 0){
        game.startGame("easy");
      }
      else {
        game.startGame("hard");
      }
    }
  }
}
