Table table;

//setting center for all circles
float centerX;
float centerY;

//where each track starts(inner) and ends(outer)
float[] trackInnerRadius = {100, 180, 260};
float[] trackOuterRadius = {165, 245, 330};
String[] trackNames = {"MORNING", "EVENING", "NIGHT"};

void setup() {
  size(1200, 800);
  table = loadTable("songs.csv", "header");
  centerX = width/2;
  centerY = height/2;
}
//draws the ring around the disk
void drawRing(){
  fill(154, 160, 166);
  noStroke();
  circle(centerX,centerY,725);
}

void drawVinyl(){
  fill(20);
  noStroke();
  circle(centerX,centerY,690);
}

void drawLabel(){
  fill(240, 230, 210);
  circle(centerX,centerY,160);
  //hole of the disc
  fill(30);
  circle(centerX,centerY,12);

}

void drawGrooves() {
  noFill();
  stroke(42);
  strokeWeight(1);
  for (int track = 0; track < 3; track++) {
    for (float r = trackInnerRadius[track]; r <= trackOuterRadius[track]; r += 5) {
      circle(centerX, centerY, r * 2);
    }
  }
//writing out the periods of time
   noStroke();
   fill(120);
   textAlign(CENTER, CENTER);
   textSize(9);
   for (int track = 0; track < 3; track++) {
    text(trackNames[track], centerX, centerY - trackOuterRadius[track] - 8);
   }
 }


void draw() {
  background(52, 58, 70);
  drawRing();
  drawVinyl();
  drawLabel();
  drawGrooves();



  //diameters for the grooves
  float[] grooves = {190, 280, 370, 450, 524};

  noStroke();
  fill(230);
  //Fitting the data on the grooves
  for (int i = 0; i < table.getRowCount(); i++) {
    int g = i / 21;
    float angle = TWO_PI * (i % 21) / 21;
    float r = grooves[g] / 2;
    circle(width / 2 + cos(angle) * r, height / 2 + sin(angle) * r, 10);
  }
//grouping system for the songs
  for (TableRow row : table.rows()) {
    String Date =row.getString("Date");
    String Song = row.getString("Song");
    String Artist = row.getString("Artist");
    int BPM = row.getInt("BPM");
    String Genre = row.getString("Genre");
    int Plays = row.getInt("Plays");

    String group = groupGenre(Genre);
  }
}

//generalization for thr group
String groupGenre(String genre) {
  String lowerGenre = genre.toLowerCase();

  if (lowerGenre.contains("soul") && !lowerGenre.contains("rnb")) {
    return "soul";
  } else if (lowerGenre.contains("rnb")) {
    return "rnb";
  } else if (lowerGenre.contains("trap")) {
    return "trap";
  } else if (lowerGenre.contains("hip-hop") || lowerGenre.contains("rap")) {
    return "hip-hop";
  } else if (lowerGenre.contains("afro")) {
    return "afro";
  } else if (lowerGenre.contains("house")) {
    return "house";
  } else {
    return "pop";
  }
}
