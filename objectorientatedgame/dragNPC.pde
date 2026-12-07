class DragNPC { //<>//

  PVector position;
  PVector size;

  DragNPC(float tempX, float tempY) {

    position = new PVector(tempX, tempY);
    size = new PVector(40, 40);
  }

  void drag() {

    strokeWeight(2);
    stroke(0);
    fill(0, 0, 255);
    ellipse(mouseX, mouseY, size.x, size.y);
  }
}
