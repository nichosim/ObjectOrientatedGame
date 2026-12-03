boolean isPlaying = true;

ArrayList<Table> tables = new ArrayList<Table>(4);

OrderTable orderTable;
Player player;
NPC npc;

//Array<Table> tables = int new[5]; //use arraylist for tables later

void setup() {
  size(600, 700);

  for(int t = 0; t < 4; t++) {
    tables.add(new Table(100, 175));
    tables.add(new Table(500, 175));
    tables.add(new Table(100, 425));
    tables.add(new Table(500, 425));
  }
  
  orderTable = new OrderTable();
  player = new Player();
  npc = new NPC();
}

void draw() {
  if (isPlaying == true) {

    background(255);

    //enviornment
    for(int t = 0; t < tables.size(); t++) {
      Table table = tables.get(t);
      table.displayTable();
    }
    
    orderTable.displayOrderTable();

    //player
    player.displayPlayerRegular();

    //NPC
    npc.displayNPC();
  } else {
    background(0);
  }
}

void mousePressed() {
  isPlaying = !isPlaying;
}
