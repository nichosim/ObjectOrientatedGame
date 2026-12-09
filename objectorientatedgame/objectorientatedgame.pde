//Timers
float gameTimer = 0; //value of the game time starts at 0
float maxGameTimer = 180; //value caps at 180seconds

float NPCTimer = 0; //npc timer starts at 0
float maxNPCTimer = 50; //timer caps at 50 seconds

//table top left
float orderTimer1 = 0; //timer for NPCS ordering food

//table top right
float orderTimer2 = 0; //timer for NPCS ordering food

//table bottom left
float orderTimer3 = 0; //timer for NPCS ordering food

//table bottom right
float orderTimer4 = 0; //timer for NPCS ordering food

float maxOrderTimer = 50; //timer caps at 50 seconds

//Start condition
boolean isPlaying = false; //game is not playing

//Player sprites
boolean waiterRegularSpawn = false;
boolean waiterBusySpawn = false;

//Score
float score = 0; //score player starts with at start of game
float minimumScore = 1000; //minimum score needed to win game

//boolean statements for player movement
boolean up  = false;
boolean down = false;
boolean left = false;
boolean right = false;
boolean SPRINT = false;

//NPC controls
boolean drag = false; //boolean for if player is dragging an NPC or not
boolean npcSitting = false; //if NPC is sitting down at a table or not
boolean npcWaiting = false; //if NPC is waiting for food or not

//Player actions
boolean sendOrder1 = false;
boolean sendOrder2 = false;
boolean sendOrder3 = false;
boolean sendOrder4 = false;
boolean takeOrder = false; //if player has recieved an order from a sitting NPC
boolean cookFood = false; //if food is being cooked or not

//tables full
boolean tableLeftTop = false;
boolean tableRightTop = false;
boolean tableLeftBottom = false;
boolean tableRightBottom = false;

//ArrayLists
ArrayList<Table> tables = new ArrayList<Table>(1); //arraylist of tables
ArrayList<NPC> npcs = new ArrayList<NPC>(4); //arraylists of npcs

//classes called
NotPlaying notPlaying;
OrderTable orderTable;
WaiterRegular waiterRegular;
WaiterBusy waiterBusy;
DragNPC dragNPC;
Floor floor;
EatingNPC eatingNPC;
Soup soup;
Order order;

void setup() {
  size(500, 500); //set canvas size to 500,500
  imageMode(CENTER); //set pimages to be in centre mode
  frameRate(60); //set the framerate at 60

  for (int t = 0; t < 4; t++) { //add tables to the array
    tables.add(new Table(100, 140)); //4 tables added at different positions; top left
    tables.add(new Table(400, 140)); //top right
    tables.add(new Table(100, 320)); //bottom left
    tables.add(new Table(400, 320)); //bottom right
  }

  //new objects with positions
  notPlaying = new NotPlaying(width/2, height/2);
  orderTable = new OrderTable(0, 439);
  waiterRegular = new WaiterRegular(width/2, height/2);
  waiterBusy = new WaiterBusy(width/2, height/2);
  dragNPC = new DragNPC(mouseX, mouseY);
  floor = new Floor();
  eatingNPC = new EatingNPC();
  soup = new Soup();
  order = new Order();
}

void draw() {
  //if the game is playing, execute the following block of code
  if (isPlaying == true) {

    background(255);
    waiterRegularSpawn = true;
    gameTimer += 0.015; //for every frame, add this amount to the gameTimer, in decimal because framerate is high
    println(gameTimer); //print in gameTimer to show the time that has passed

    //floor tiles
    floor.displayFloor();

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
    if (waiterRegularSpawn == true) {
      waiterRegular.displayWaiterRegular();
      waiterRegular.waiterRegularMove(up, down, left, right, SPRINT); //pass booleans to waiterRegular class & call WaiterRegularMove function
    }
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

    //if click on a table, then put npc at table
    //for top left table
    if ((mousePressed) && (mouseX > 40) && (mouseX < 150) && (mouseY > 90) && (mouseY < 200) && (drag == true)) {
      drag = false;
      tableLeftTop = true; //make that table full
    }

    //place npc at that table
    if (tableLeftTop == true) {
      eatingNPC.eatingNPCDisplay(100, 100);
      orderTimer1 += 0.15; //start counting the timer for NPC to order
    }

    //for top right table
    if ((mousePressed) && (mouseX > 340) && (mouseX < 440) && (mouseY > 90) && (mouseY < 200) && (drag == true)) {
      drag = false;
      tableRightTop = true;
    }

    if (tableRightTop == true) {
      eatingNPC.eatingNPCDisplay(400, 100);
      orderTimer2 += 0.15; //start counting the timer for NPC to order
    }

    //for bottom left table
    if ((mousePressed) && (mouseX > 40) && (mouseX < 150) && (mouseY > 260) && (mouseY < 370) && (drag == true)) {
      drag = false;
      tableLeftBottom = true;
    }

    if (tableLeftBottom == true) {
      eatingNPC.eatingNPCDisplay(100, 280);
      orderTimer3 += 0.15; //start counting the timer for NPC to order
    }

    //for bottom right table
    if ((mousePressed) && (mouseX > 340) && (mouseX < 440) && (mouseY > 260) && (mouseY < 370) && (drag == true)) {
      drag = false;
      tableRightBottom = true;
    }

    if (tableRightBottom == true) {
      eatingNPC.eatingNPCDisplay(400, 280);
      orderTimer4 += 0.15; //start counting the timer for NPC to order
    }


    //for order table
    // if((mousePressed) && (mouseX > 40) && (mouseX < 140) && (mouseY > 90) && (mouseY < 200) && (drag == true)) {
    // drag = false;

    //if orderTimers equal to max then set them 0 and display order
    if (orderTimer1 >= maxOrderTimer) {

      orderTimer1 -= 0.15; //stop timer
      sendOrder1 = true; //set send order to true
      if (sendOrder1 == true) {
        order.displayOrder(60, 60); //spawn order request
      }
    }

    if (orderTimer2 >= maxOrderTimer) {

      orderTimer2 -= 0.15; //stop timer
      sendOrder2 = true; //set send order to true
      if (sendOrder2 == true) {
        order.displayOrder(360, 60); //spawn order request
      }
    }

    if (orderTimer3 >= maxOrderTimer) {

      orderTimer3 -= 0.15; //stop timer
      sendOrder3 = true; //set send order to true
      if (sendOrder3 == true) {
        order.displayOrder(60, 240); //spawn order request
      }
    }

    if (orderTimer4 >= maxOrderTimer) {

      orderTimer4 -= 0.15;
      sendOrder4 = true; //set send order to true
      if (sendOrder4 == true) {
        order.displayOrder(360, 240); //spawn order request
      }
    }
    
    cookFood = true;

    if (cookFood == true) {
      soup.displaySoup(50, 460);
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

  if (isPlaying == false && mouseX > width/2 - 290/2 && mouseX < width/2 + 290/2 && mouseY > height/2 - 110/2 && mouseY < height/2 + 110/2) {
    isPlaying = true;
    //if mouse is over a certain area, set the boolean to opposite of what it is currently at (true to false; false to true)
  }
}
