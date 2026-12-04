float gameTimer = 0; //value of the game time starts at 0
float maxGameTimer = 180; //value caps at 180seconds

float NPCTimer = 0; //npc timer starts at 0
float maxNPCTimer = 50; //timer caps at 10 seconds

int gameLength = 0;

boolean isPlaying = false; //game is not playing
boolean up  = false;
boolean down = false;
boolean left = false;
boolean right = false;
boolean SPRINT = false;

ArrayList<Table> tables = new ArrayList<Table>(1); //arraylist of tables
ArrayList<NPC> npcs = new ArrayList<NPC>(4); //arraylists of npcs

NotPlaying notPlaying;
OrderTable orderTable;
Player player;

void setup() {
  size(500, 500);
  imageMode(CENTER);

  gameTimer += 1;

  for (int t = 0; t < 4; t++) { //add tables to the array
    tables.add(new Table(100, 140));
    tables.add(new Table(400, 140));
    tables.add(new Table(100, 320));
    tables.add(new Table(400, 320));
  }

  notPlaying = new NotPlaying(width/2, height/2);

  orderTable = new OrderTable(0, 439);

  player = new Player(width/2, height/2);
}

void draw() {
  //if the game is playing, execute the following block of code
  if (isPlaying == true) {

    background(255);

    //floor tile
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

    //enviornment
    for (int t = 0; t < tables.size(); t++) {
      Table table = tables.get(t);
      table.displayTable();
    }

    orderTable.displayOrderTable();

    //player
    player.displayPlayerRegular();
    player.playerMove(up, down, left, right, SPRINT);

    //NPC
    NPCTimer += 1;
    if (NPCTimer > maxNPCTimer) {
      //reset timer
      NPCTimer = 0;
      //game timer
      gameTimer+= 1;
      //add NPC
      npcs.add(new NPC(width/2, 50));
    }

    for (int n = 0; n < npcs.size(); n++) {
      NPC npc = npcs.get(n);
      npc.displayNPC();
    }

    if (npcs.size() > 0) {
      maxNPCTimer = 1000000000;
    } else {
      maxNPCTimer = 40;
    }

    //if game is not playing, do this
  } else {
    background(0);
    notPlaying.displayNotPlaying();

    //set npctimer to 0 and clear all current npcs
    NPCTimer = 0;
    if (npcs.size() > 0) {
      npcs.clear();
    }
  }
}

void keyPressed() {

  if (key == 'w' || keyCode == UP) {
    up = true;
  }

  if (key == 's' || keyCode == DOWN) {
    down = true;
  }

  if (key == 'a' || keyCode == LEFT) {
    left = true;
  }

  if (key == 'd' || keyCode == RIGHT) {
    right = true;
  }

  if (keyCode == SHIFT) {
    SPRINT = true;
  }
}

 void keyReleased() {
   
   if (key == 'w' || keyCode == UP) {
    up = false;
  }

  if (key == 's' || keyCode == DOWN) {
    down = false;
  }

  if (key == 'a' || keyCode == LEFT) {
    left = false;
  }

  if (key == 'd' || keyCode == RIGHT) {
    right = false;
  }

  if (keyCode == SHIFT) {
    SPRINT = false;
  }
   
 }

void mousePressed() {

  if (mouseX > width/2 - 290/2 && mouseX < width/2 + 290/2 && mouseY > height/2 - 110/2 && mouseY < height/2 + 110/2) {
    isPlaying = !isPlaying;
    //if mouse is over a certain area, set the boolean to opposite of what it is currently at (true to false; false to true)

    //this was supposed to be the if mousepressed on npc, despawn it and then spawn dragNPC at mouse location
    //and then it would've been, if dragNPC and then click at (insert location of a table) despawn dragNPC and spawn foodNPC
    /*if(isPlaying = true && npcs.size() > 1 && gameTimer <= 5 &&) {
     npcs.clear();
     } */
  }
}
