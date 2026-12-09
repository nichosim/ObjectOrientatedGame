class NPC {
  
  //i did not have time to make sprites
  PVector position;
  PVector size;
  PVector velocity;

  NPC(float tempX, float tempY) {

    position = new PVector(tempX, tempY);
    size = new PVector(40, 40);
    //velocity = new PVector();
    //also did not have time to animate the customers walking, they just get dragged lol..
  }

  void displayNPC() {

    strokeWeight(2);
    stroke(0);
    fill(0, 0, 255);
    ellipse(position.x, position.y, size.x, size.y);
  }
}
