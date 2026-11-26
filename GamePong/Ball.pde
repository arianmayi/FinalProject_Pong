/*
-controls ball positon, speed, movement
-Handles bouncing off the top and bottom of the walls (boundries of the game)
-Detects collisions with player and AI paddles
-Resets the ball after a player scores
*/

class Ball{
  
 float x;
 float y;
 float radius;
 
 float speed_x;
 float speed_y;
 
 Ball(){
   x = width/2;
   y = height/2;
   
   radius = 8;
   
   speed_x = 5;
   speed_y = 3;
 }
  
  //moves ball across screen
  void update(){
   x+= speed_x;
   y+= speed_y;
   
   //handles bouncing off the top/bottom of walls
   if(y - radius <= 0){
    y = radius;
    speed_y = abs(speed_y);
     
   }
   
   else if(y + radius >= height){
    y = height - radius;
    speed_y = -abs(speed_y);
   }
  }
  
  void display(){
    noStroke();
    fill(255);
    ellipse(x,y, radius*2, radius*2);
       
  }
  
  void check_paddle_collision(Paddle paddle){
   boolean horizontal_collision = x + radius >= paddle.x && x - radius <= paddle.x + paddle.paddle_width;
   
   boolean vertical_collision = y + radius >= paddle.y && y - radius <= paddle.y + paddle.paddle_Height;
   
   if(horizontal_collision && vertical_collision){
     
    //bounce away from the paddle
    if(speed_x < 0){
     x = paddle.x + paddle.paddle_width + radius;
     speed_x = abs(speed_x);
    }
    else{
     x = paddle.x - radius;
     speed_x = -abs(speed_x);
    }
   }
  }
  
  //returns true if the ball passes the left edge
  boolean passed_left_edge(){
   return x + radius < 0; 
  }
  
  //returns true if the ball passes the right edge
  boolean passed_right_edge(){
   return x - radius > width; 
  }
  
  //resets the ball to the center after a point
  void reset(){
   x = width/2;
   y = height/2;
   
   //reverse horiztonal direction
   speed_x = -speed_x;
   speed_y = random(-3, 3);
   
   if(abs(speed_y) < 1){
    speed_y = 2; 
   }
  }
}
