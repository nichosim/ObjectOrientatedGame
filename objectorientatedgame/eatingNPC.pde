class EatingNPC {
  
  PVector position;
  PVector size;
  
  EatingNPC() {
    
    size = new PVector(40, 40);
    
  }

  void eatingNPCDisplay(float tempX, float tempY) {
    
    position = new PVector(tempX, tempY);
    strokeWeight(2);
    stroke(0);
    fill(0, 0, 255);
    ellipse(tempX, tempY, size.x, size.y);
  }
}
