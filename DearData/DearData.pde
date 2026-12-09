Table table;

boolean showKey = false;
boolean pulsing = false;

//which time of day is shown (-1 = all)
int trackShown = -1;

String[] groupNames = {"hip-hop", "rnb", "trap", "soul", "house", "pop", "afro"};

//every different date, once each
StringList days = new StringList();

Vinyl vinyl;
Key songKey;
ArrayList<Song> songs = new ArrayList<Song>();


void setup() {
  size(1200, 800);
  table = loadTable("songs.csv", "header");
  //collect each date once as there are 3 dates each
  for (TableRow row : table.rows()) {
    String date = row.getString("Date");
    if (!days.hasValue(date)) {
      days.append(date);
    }
  }

  vinyl = new Vinyl(width/2, height/2);
  songKey = new Key();

  for (TableRow row : table.rows()) {
    songs.add(new Song(row));
  }
}


void draw() {
  background(52, 58, 70);
  vinyl.drawRing();
  vinyl.drawVinyl();
  vinyl.drawLabel();
  vinyl.drawGrooves();
  vinyl.drawDays();

  noStroke();

  for (Song s : songs) {
    s.display();
  }

  //to show key
  if (showKey) {
    songKey.display();
  }

  //hint and bpm source
  noStroke();
  fill(220);
  textSize(11);
  textAlign(LEFT, BOTTOM);
  text("Press K for key", 30, height - 20);
  textAlign(RIGHT, BOTTOM);
  text("BPM data: songbpm.com", width - 30, height - 20);
}


color groupColour(String group) {
  if (group.equals("hip-hop")) return color(255, 107, 61);
  if (group.equals("trap"))    return color(176, 124, 255);
  if (group.equals("rnb"))     return color(255, 95, 162);
  if (group.equals("soul"))    return color(224, 179, 65);
  if (group.equals("afro"))    return color(76, 208, 125);
  if (group.equals("house"))   return color(255, 225, 77);
  return color(63, 193, 255);  // pop
}


void keyPressed() {
  if (key == 'k' || key == 'K') {
    showKey = !showKey;
  }

  if (key == ' ') pulsing = !pulsing;

  //1 2 3 show one time of day, 0 shows all
  if (key == '1') trackShown = 0;
  if (key == '2') trackShown = 1;
  if (key == '3') trackShown = 2;
  if (key == '0') trackShown = -1;
}
