Table table;

//setting center for all circles
float centerX;
float centerY;

//where each track starts(inner) and ends(outer)
float[] trackInnerRadius = {100, 180, 260};
float[] trackOuterRadius = {165, 245, 330};
String[] trackNames = {"MORNING", "EVENING", "NIGHT"};

//every different date, once each
StringList days = new StringList();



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
  centerX = width/2;
  centerY = height/2;
}
//draws the ring around the disk
void drawRing() {
  fill(240, 230, 210);
  noStroke();
  circle(centerX, centerY, 725);
}
//whole disk
void drawVinyl() {
  fill(20);
  noStroke();
  circle(centerX, centerY, 690);
}


//small circle in the middle
void drawLabel() {
  fill(240, 230, 210);
  circle(centerX, centerY, 160);
  //hole of the disc
  fill(30);
  circle(centerX, centerY, 12);
}

//direction of each day, clockwise from the top
float dayAngle(int dayNumber) {
  return -HALF_PI + TWO_PI * (dayNumber + 0.5) / days.size();
}

//dots and dates around the ring
void drawDays() {
  textAlign(CENTER, CENTER);
  for (int i = 0; i < days.size(); i++) {
    float angle = dayAngle(i);

    //dot on the ring
    fill(40);
    circle(centerX + cos(angle) * 354, centerY + sin(angle) * 354, 6);

    //day number just outside the ring
    int dayNumber = int(days.get(i).substring(0, 2));
    fill(205);
    textSize(11);
    text(dayNumber, centerX + cos(angle) * 377, centerY + sin(angle) * 377);
  }
}


//grooves inside each track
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
    //center - radius = top of ring, -8 to put it into the middle
    text(trackNames[track], centerX, centerY - trackOuterRadius[track] - 8);
  }
}





void draw() {
  background(52, 58, 70);
  drawRing();
  drawVinyl();
  drawLabel();
  drawGrooves();
  drawDays();

  noStroke();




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

//generalization for the group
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
