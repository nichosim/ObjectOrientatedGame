float gameTimer = 0; //value of the game time starts at 0
float maxGameTimer = 180; //value caps at 180seconds

float NPCTimer = 0; //npc timer starts at 0
float maxNPCTimer = 10; //timer caps at 10 seconds

boolean isPlaying = false; //game is not playing

ArrayList<Table> tables = new ArrayList<Table>(4);
ArrayList<NPC> npcs = new ArrayList<NPC>(4);

NotPlaying notPlaying;
OrderTable orderTable;
Player player;

void setup() {
  size(600, 700);
  imageMode(CENTER);

  gameTimer += 1;

  for (int t = 0; t < 4; t++) {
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
      maxNPCTimer = 0;
      //add NPC
      npcs.add(new NPC(width/2, 150));
    }

      for (int n = 0; n < npcs.size(); n++) {
        NPC npc = npcs.get(n);
        npc.displayNPC();
      }
    } else {
      background(0);
       notPlaying.displayNotPlaying();
    }
  }

  void mousePressed() {
    isPlaying = !isPlaying;
  }
