class Table { //create class for table

  PVector position; //use pvector for table position
  PVector size;

  Table(float tempX, float tempY) {
    position = new PVector(tempX, tempY);
    size = new PVector(20, 20);
  }

  void displayTable() {
    //Table
    rectMode(CENTER);
    strokeWeight(2);
    stroke(0);
    fill(210, 170, 110);
    //Table
    rect(position.x, position.y, size.x + 60, size.y + 30);
    //Above Chair
    ellipse(position.x, position.y - 40, size.x, size.y);
    //Bottom Chair
    ellipse(position.x, position.y + 40, size.x, size.y);
  }
}
