class Order {

  PImage order; //image from https://www.clipsafari.com/clips/o48421-blank-speech-bubble
  PImage soupSprite; //image sourced from: https://zeldawiki.wiki/wiki/Creamy_Meat_Soup
  PVector position;
  PVector size;

  Order() {
    
    size = new PVector(40, 40);
    
    order = loadImage("speechBubble.png");
    soupSprite = loadImage("soupSprite.png");
    
  }

  void displayOrder(float tempX, float tempY) {
    
    position = new PVector(tempX, tempY);
    
    image(order, position.x, position.y, size.x, size.y);
    image(soupSprite, position.x, position.y-8, size.x-10, size.y-10);
    
  }
}
