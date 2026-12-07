float gameTimer = 0; //value of the game time starts at 0
float maxGameTimer = 180; //value caps at 180seconds

float NPCTimer = 0; //npc timer starts at 0
float maxNPCTimer = 50; //timer caps at 10 seconds

boolean isPlaying = false; //game is not playing
//boolean statements for player movement
boolean up  = false;
boolean down = false;
boolean left = false;
boolean right = false;
boolean SPRINT = false;

//NPC controls
boolean drag = false; //boolean for if player is dragging an npc or not
boolean npcSitting = false;
float tableFull;

ArrayList<Table> tables = new ArrayList<Table>(1); //arraylist of tables
ArrayList<NPC> npcs = new ArrayList<NPC>(4); //arraylists of npcs

//classes called
NotPlaying notPlaying;
OrderTable orderTable;
Player player;
DragNPC dragNPC;

void setup() {
  size(500, 500); //set canvas size to 500,500
  imageMode(CENTER); //set pimages to be in centre mode
  frameRate(60); //set the framerate at 60

  for (int t = 0; t < 4; t++) { //add tables to the array
    tables.add(new Table(100, 140)); //4 tables added at different positions
    tables.add(new Table(400, 140));
    tables.add(new Table(100, 320));
    tables.add(new Table(400, 320));
  }

  //new objects with positions
  notPlaying = new NotPlaying(width/2, height/2);

  orderTable = new OrderTable(0, 439);

  player = new Player(width/2, height/2);

  dragNPC = new DragNPC(mouseX, mouseY);
}

void draw() {
  //if the game is playing, execute the following block of code
  if (isPlaying == true) {

    background(255);
    gameTimer += 0.015; //for every frame, add this amount to the gameTimer, in decimal because framerate is high
    println(gameTimer); //print in gameTimer to show the time that has passed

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

    //enviornment
    //an array of tables which are displayed by calling the displayTable function
    for (int t = 0; t < tables.size(); t++) {
      Table table = tables.get(t);
      table.displayTable();
    }

    //call displayOrderTable function
    orderTable.displayOrderTable();

    //player
    //call player functions
    player.displayPlayerRegular();
    player.playerMove(up, down, left, right, SPRINT); //pass booleans to player class & call playerMove function

    //NPC
    NPCTimer += 0.5; //add 1 for every frame that passes to the NPCTimer
    //if NPCTimer is greater than maxNPCTimer than reset the timer and add NPC
    if (NPCTimer > maxNPCTimer) {
      //reset timer
      NPCTimer = 0;
      //add NPC
      npcs.add(new NPC(width/2, 50));
    }

    for (int n = 0; n < npcs.size(); n++) {
      NPC npc = npcs.get(n);
      npc.displayNPC();
      //if click on where NPC spawns, the array is cleared
      if ((mousePressed) && (mouseX > 230) && (mouseX < 270) && (mouseY > 0) && (mouseY < 70) && (npcs.size() > 0)) {
        npcs.clear();
        drag = true; //set drag boolean to true
      }
    }
    
    //if drag is set to true, a npc will spawn under the mouse which can be dragged around the map
    if (drag == true) {
      dragNPC.drag();
    }


    //if NPC array size exceeds 0(1), than set maxNPCTimer at unreachable point so no other NPCS spawn
    if (npcs.size() > 0) {
      maxNPCTimer = 1000000000;
    } else {
      maxNPCTimer = 40;
    }

    //if gameTimer is more or equal to maxGameTimer, end game
    if (gameTimer >= maxGameTimer) {
      isPlaying = false;
    }

    //for top left table
    //if(mousePressed && mouseX >

    //for top right table

    //for bottom left table

    //for bottom right table

    //for order table

    //if game is not playing, do this
  } else {
    gameTimer = 0;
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

  //movement for player WASD, arrows, and shift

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

  //stop if not being pressed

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
