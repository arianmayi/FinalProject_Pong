/*
-Controls the computer opponent paddle
-trakcs the balls vertical position
-moves the paddle towards the ball to block shots
-adjudjts movement (tracking speed) based on difficulty - easy mode = slow tracking, hard mode = quicker tracking
*/

class AI_Paddle extends Paddle{
 
  //constructor
  AI_Paddle(float x, float y, float speed){
   super(x,y,speed);

  }
  
  //moves computer paddle toward the ball
  void update(float ballY){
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
