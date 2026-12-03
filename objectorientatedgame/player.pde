class Player {
 
 //Sprites made in LibreSprite by me
 //Waiter busy PImages (holding food)
 PImage waiterBusy_front;
 PImage waiterBusy_side;
 PImage waiterBusy_walk1;
 PImage waiterBusy_walk2;
 
 //Waiter regular PImages (not holding food)
 PImage waiterRegular_front;
 PImage waiterRegular_side;
 PImage waiterRegular_walk1;
 PImage waiterRegular_walk2;
 
 PVector position;
 PVector size;
 PVector velocity;
 PVector acceleration;
 
 Player(float tempX, float tempY) {
 
 position = new PVector(tempX, tempY);
 size = new PVector(32, 40);
 velocity = new PVector(10, 10);
 acceleration = new PVector(4, 4);
 }
 
 void displayPlayerRegular() {
 
 waiterRegular_front = loadImage("waiterRegular_front.png");
 image(waiterRegular_front, position.x, position.y, size.x, size.y);
 
 }
 
 void movePlayer() {
     
 }
 
 void keyPressed() {
   
   if(keyCode == SHIFT) {
    
     position.add(acceleration);
     
   }
 }
 
 
 void playerChecksEdges() {
 
 //use constrain to stop player from going off edge
 }
 }
