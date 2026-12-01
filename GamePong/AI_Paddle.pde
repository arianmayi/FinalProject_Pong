/*
-Controls the computer opponent paddle
-trakcs the balls vertical position
-moves the paddle towards the ball to block shots
-adjudjts movement (tracking speed) based on difficulty - easy mode = slow tracking, hard mode = quicker tracking
*/

class AI_Paddle extends Paddle{
 
  //changes the way the AI paddle reacts towards the ball to make the game more fair
  float targetY;
  int reactionDelay;
  int frameCounter;

  //constructor
  AI_Paddle(float x, float y, float speed, int reactionDelay){
   super(x,y,speed);
   
   this.reactionDelay = reactionDelay;
   this.frameCounter = 0;
   this.targetY = y + paddle_Height/2;
  }
  
  //moves computer paddle toward the ball
  void update(float ballY){
    
   frameCounter++;
   
   //only look at the ball after the reaction delay
   if(frameCounter >= reactionDelay){
    targetY = ballY;
    frameCounter = 0;
   }
   
   float paddle_center = y + paddle_Height/2; 
   
   if(ballY > paddle_center + 5){
    move(1); 
   }
   else if(ballY < paddle_center - 5){
    move(-1); 
   }
  }
  
  //AI paddle display
  void display(){
   noStroke();
   fill(255,70,90);
   rect(x,y,paddle_width, paddle_Height, 4);
    
  }
  
  
}
