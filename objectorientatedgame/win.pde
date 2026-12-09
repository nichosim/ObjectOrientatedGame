class Win {

  PImage win; //image from: https://www.flaticon.com/free-icon/win_2374896
  PVector position;
  PVector size;

  Win(float tempX, float tempY) {
    win = loadImage ("win.png");

    position = new PVector(tempX, tempY);
    size = new PVector(100, 100);
  }

  void displayWin() {
    image(win, position.x, position.y, size.x, size.y);
  }
}
