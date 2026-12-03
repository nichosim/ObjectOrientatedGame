class OrderTable { //create orderTable class
  
  PVector position; //create PVector for ordertable position
  PVector size;
  
 OrderTable(float tempX, float tempY) { //declare orderTable constructor
  
  position  = new PVector(tempX, tempY); //declare pvector position
  size = new PVector(250, 80);
 }
  
  void displayOrderTable() { //function to display ordertable
   
    rectMode(CORNER); //change rectmode to corner
    strokeWeight(2);
    stroke(0);
    fill(255);
    rect(position.x, position.y, size.x, size.y); //use rect for ordertable using pvector position
    
  }
}
