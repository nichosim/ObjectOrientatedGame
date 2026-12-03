class NotPlaying {
  
  PImage startButton;
  
  PVector position;
  PVector size;
  
  NotPlaying(float tempX, float tempY) {
    
    position = new PVector(tempX, tempY);
    size = new PVector(300, 120);
    
  }
  
  void displayNotPlaying() {
    
    //notPlaying screen
    startButton = loadImage("startButton.png");
    image(startButton, position.x, position.y, size.x, size.y);
     //hello
  }
}
