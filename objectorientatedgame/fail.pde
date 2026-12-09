class Fail {
  
  PImage fail; //image from: https://www.gracejudson.com/what-is-your-failure-saying-about-success/
  PVector position;
  PVector size;
  
  Fail(float tempX, float tempY) {
  
    fail = loadImage("fail.png");
    
    position = new PVector(tempX, tempY);
    size = new PVector(100, 100);
    
  }
  
  void displayFail() {
    
    image(fail, position.x, position.y, size.x, size.y);
  }
}
    
