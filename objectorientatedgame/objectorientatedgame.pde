
float gameTimer = 0; //value of the game time starts at 0
float maxGameTimer = 180; //value caps at 180seconds

float NPCTimer = 0; //npc timer starts at 0
float maxNPCTimer = 50; //timer caps at 10 seconds

boolean isPlaying = false; //game is not playing

ArrayList<Table> tables = new ArrayList<Table>(4); //arraylist of tables
ArrayList<NPC> npcs = new ArrayList<NPC>(4); //arraylists of npcs

NotPlaying notPlaying;
OrderTable orderTable;
Player player;

void setup() {
  size(600, 700);
  imageMode(CENTER);

  gameTimer += 1;

  for (int t = 0; t < 4; t++) { //add tables to the array
    tables.add(new Table(100, 175));
    tables.add(new Table(500, 175));
    tables.add(new Table(100, 425));
    tables.add(new Table(500, 425));
  }

  notPlaying = new NotPlaying(width/2, height/2);

  orderTable = new OrderTable(0, 619);

  player = new Player(width/2, height/2);
}

void draw() {
  //if the game is playing, execute the following block of code
  if (isPlaying == true) {

    background(255);

    //enviornment
    for (int t = 0; t < tables.size(); t++) {
      Table table = tables.get(t);
      table.displayTable();
    }

    orderTable.displayOrderTable();

    //player
    player.displayPlayerRegular();

    //NPC
    NPCTimer += 1;
    if (NPCTimer > maxNPCTimer) {
      //reset timer
      NPCTimer = 0;
      //add NPC
      npcs.add(new NPC(width/2 + random(-100, 100), 150));
    }

    for (int n = 0; n < npcs.size(); n++) {
      NPC npc = npcs.get(n);
      npc.displayNPC();
    }

    if (npcs.size() > 3) {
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
    player.position.y = player.position.y + player.velocity.y - 20; //velocity added to position for movement
    
  }
  
  if (key == 's' || keyCode == DOWN) {
    player.position.y = player.position.y + player.velocity.y;
  }
  
  if(key == 'a' || keyCode == LEFT) {
    player.position.x = player.position.x + player.velocity.x - 20;
    
  }
  
  if(key == 'd' || keyCode == RIGHT) {
    player.position.x = player.position.x + player.velocity.x;
  }
  
  if(keyCode == SHIFT) {
}
}

void mousePressed() {

  if (mouseX > width/2 - 290/2 && mouseX < width/2 + 290/2 && mouseY > height/2 - 110/2 && mouseY < height/2 + 110/2) {
    isPlaying = !isPlaying;
    //if mouse is over a certain area, set the boolean to opposite of what it is currently at (true to false; false to true)
  }
}
