class Player {
  
  //Player name is Evan, aww
  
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
    velocity = new PVector(2, 2);
    acceleration = new PVector(0.5, 0.5);
  }

  void displayPlayerRegular() {

    waiterRegular_front = loadImage("waiterRegular_front.png");
    image(waiterRegular_front, position.x, position.y, size.x, size.y);
  }

  void playerMove(boolean up, boolean down, boolean left, boolean right, boolean SPRINT) {

    if (up == true) {
      position.y = position.y + velocity.y * -1;
    }
    if (down == true) {
      position.y = position.y + velocity.y;
    }

    if (left == true) {
      position.x = position.x + velocity.y *-1;
    }
    if (right == true) {
      position.x = position.x + velocity.y;
    }
    if (SPRINT == true) {
      acceleration.limit(0.5); //limit sprint to 0.5
      velocity.add(acceleration); //if spritning, add acceleration
      //sprinting is a little wonky, you have to press wasd or arrows before and then press sprint button to work :(
    } else {
      velocity.x = 2;
      velocity.y = 2;
    }
    position.x = constrain(position.x, 0+32/2, 500-32/2); //constrain x position to stay on screen
    position.y = constrain(position.y, 0+40/2, 500-40/2); //cpnstrain y position to stay on screen
  }


  void playerChecksTables() {
    //use constrain to stop player from going off edge
    //if(position.x or position.y in this table)
    //put position here

    //if(position.x or position.y in this table)
    //put position here

    //if(position.x or position.y in this table)
    //put position here

    //if(position.x or position.y in this table)
    //put position here
  }
}
