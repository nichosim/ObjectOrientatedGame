class NPC {

  PVector position;
  PVector size;
  PVector velocity;

  NPC(float tempX, float tempY) {

    position = new PVector(tempX, tempY);
    size = new PVector(40, 40);
    //velocity = new PVector();
  }

  void displayNPC() {

    strokeWeight(2);
    stroke(0);
    fill(0, 0, 255);
    ellipse(position.x, position.y, size.x, size.y);
  }

  void dragNPC() {
    //if mouse clicks on the area where NPCS spawn, then the first NPC in an array is cleared
    //this function is then called, which follows players mouse
    //if mouse clicks over an area which contains a table, then this function stops being displayed

    ellipse(mouseX, mouseY, size.x, size.y);
  }
}
