class WaiterBusy {

  //just copied waiterRegular code and changed it to say waiterBusy instead so i dont have to recode it
  //nvm im not even gonna use this sigh :(

  //Sprites made in LibreSprite by me
  //Waiter busy PImages (holding food)
  PImage waiterBusy_front;
  PImage[] waiterBusyWalk;

  PVector position;
  PVector size;
  PVector velocity;
  PVector acceleration;

  boolean walkLeft = false;
  boolean walkRight = false;
  int waiterFrame;

  WaiterBusy(float tempX, float tempY) {

    position = new PVector(tempX, tempY);
    size = new PVector(32, 40);
    velocity = new PVector(2, 2);
    acceleration = new PVector(0.5, 0.5);

    waiterBusyWalk = new PImage[3];
    waiterBusyWalk[0] = loadImage("waiterBusy_side.png"); ////this from the spriteSwapping part 4 noMatrix complete
    waiterBusyWalk[1] = loadImage("waiterBusy_walk1.png");
    waiterBusyWalk[2] = loadImage("waiterBusy_walk2.png");

    waiterBusy_front = loadImage("waiterBusy_front.png");
  }

  void displayWaiterBusy() {

    if (frameCount % 20 == 0) {
      waiterFrame = (waiterFrame + 1) % waiterBusyWalk.length; //this from the spriteSwapping part 4 noMatrix complete
    }
  }
  void waiterBusyMove(boolean up, boolean down, boolean left, boolean right, boolean SPRINT) {

    if (up == true) {
      position.y = position.y + velocity.y * -1;
    }
    if (down == true) {
      position.y = position.y + velocity.y;
    }

    if (left == true) {
      walkLeft = true;
      image(waiterBusyWalk[waiterFrame], position.x, position.y, size.x, size.y);
      position.x = position.x + velocity.y *-1;
    } else {
      walkLeft = false;
      if (walkRight == false) {
        image(waiterBusy_front, position.x, position.y, size.x, size.y);
      }
    }

    if (right == true) {
      walkRight = true;
      pushMatrix();
      scale(-1, 1);
      image(waiterBusyWalk[waiterFrame], -position.x, position.y, size.x, size.y);
      position.x = position.x + velocity.y;
      popMatrix();
    } else {
      walkRight = false;
      if (walkLeft == false) {
        image(waiterBusy_front, position.x, position.y, size.x, size.y);
      }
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


  void waiterBusyChecksTables() {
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
