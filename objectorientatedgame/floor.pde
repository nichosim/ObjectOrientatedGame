class Floor {
  //I didn't want to see the floor loop in main tab

  Floor() {
  }
  void displayFloor() {

    //floor tile using a for loop
    for (int tile1 = 1; tile1 > 0 && tile1 < 500; tile1 = tile1 + 80) {
      rectMode(CORNER);
      strokeWeight(1);
      stroke(0);
      fill(240, 186, 186);
      rect(tile1, 0, 40, 40); // top row
      rect(tile1 + 40, 40, 40, 40); //second row
      rect(tile1, 80, 40, 40); //third row
      rect(tile1 + 40, 120, 40, 40); //fourth row
      rect(tile1, 160, 40, 40); //fifth row
      rect(tile1 + 40, 200, 40, 40); //sixth row
      rect(tile1, 240, 40, 40); //seventh row
      rect(tile1 + 40, 280, 40, 40); //eigth row
      rect(tile1, 320, 40, 40); //ninth row
      rect(tile1 + 40, 360, 40, 40); //tenth row
      rect(tile1, 400, 40, 40); //eleventh row
      rect(tile1 + 40, 440, 40, 40); //twelth row
      rect(tile1, 480, 40, 40); //bottom row
    }
  }
}
