class NotPlaying {

  PImage startButton; //downloaded from: https://www.pngall.com/start-button-png/download/77884/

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
  }
}
