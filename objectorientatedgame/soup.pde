class Soup {
  
  PImage soupSprite; //image sourced from: https://zeldawiki.wiki/wiki/Creamy_Meat_Soup
  
  PVector position;
  PVector size;
  
  Soup() {
    
    size = new PVector(50, 45);
    soupSprite = loadImage("soupSprite.png");
  }
  
  void displaySoup(float tempX, float tempY) {
    
    position = new PVector(tempX, tempY);    
    image(soupSprite, position.x, position.y, size.x, size.y);
    
  }  
}
