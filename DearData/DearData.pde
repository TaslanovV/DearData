Table table;

boolean showKey = false;

//which time of day is shown (-1 = all)
int trackShown = -1;

String[] groupNames = {"hip-hop", "rnb", "trap", "soul", "house", "pop", "afro"};

//setting center for all circles
PVector center = new PVector();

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
  center.x = width/2;
  center.y = height/2;
}
//draws the ring around the disk
void drawRing() {
  fill(240, 230, 210);
  noStroke();
  circle(center.x, center.y, 725);
}
//whole disk
void drawVinyl() {
  fill(20);
  noStroke();
  circle(center.x, center.y, 690);
}


//small circle in the middle
void drawLabel() {
  fill(240, 230, 210);
  circle(center.x, center.y, 160);
  //hole of the disc
  fill(30);
  circle(center.x, center.y, 12);
}

//direction of each day, clockwise from the top
float dayAngle(int dayNumber) {
  float sliceSize = 360.0 / days.size();   //degrees per day
  float degrees = -90 + sliceSize * dayNumber + sliceSize / 2;   //-90 = 12 o'clock
  return radians(degrees);
}

//dots and dates around the ring
void drawDays() {
  textAlign(CENTER, CENTER);
  for (int i = 0; i < days.size(); i++) {
    float angle = dayAngle(i);

    //dot on the ring
    fill(40);
    circle(center.x + cos(angle) * 354, center.y + sin(angle) * 354, 6);

    //day number just outside the ring
    int dayNumber = int(days.get(i).substring(0, 2));
    fill(205);
    textSize(11);
    text(dayNumber, center.x + cos(angle) * 377, center.y + sin(angle) * 377);
  }
}


//grooves inside each track
void drawGrooves() {
  noFill();
  stroke(42);
  strokeWeight(1);
  for (int track = 0; track < 3; track++) {
    for (float r = trackInnerRadius[track]; r <= trackOuterRadius[track]; r += 5) {
      circle(center.x, center.y, r * 2);
    }
  }
  //writing out the periods of time
  noStroke();
  fill(120);
  textAlign(CENTER, CENTER);
  textSize(9);
  for (int track = 0; track < 3; track++) {
    //center - radius = top of ring, -8 to put it into the middle
    text(trackNames[track], center.x, center.y - trackOuterRadius[track] - 8);
  }
}



//which track each time of day goes on
int periodIndex(String period) {
  if (period.equals("Morning")) {
    return 0;
  } else if (period.equals("Evening")) {
    return 1;
  } else {
    return 2;
  }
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


//key on the left side
void Key() {
  fill(255);
  textAlign(LEFT, TOP);
  textSize(14);
  text("How to read it:", 30, 40);

  fill(190);
  textSize(12);
  text("- 1 coloured line = 1 song", 30, 70);
  text("- 1 slice = 1 day, clockwise", 30, 90);
  text("- further out on track = faster BPM", 30, 110);
  text("- longer line = more plays", 30, 130);
  text("Press: ",30,160);
  text("- 1,2,3 = morning/evening/night", 30, 190);
  text("- 0 = show all", 30, 210);

  fill(255);
  textSize(14);
  text("Genre:", 30, 230);

  //coloured line and name for each genre
  strokeWeight(5);
  strokeCap(ROUND);
  textSize(12);
  for (int i = 0; i < groupNames.length; i++) {
    float y = 260 + i * 22;
    stroke(groupColour(groupNames[i]));
    line(30, y + 7, 50, y + 7);
    noStroke();
    fill(190);
    text(groupNames[i], 60, y);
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
    String Period = row.getString("Period");

    String group = groupGenre(Genre);

    //which day
    int dayNumber = days.index(Date);
    //which track
    int track = periodIndex(Period);
    //faster songs go further out in their track
    float r = map(BPM, 70, 175, trackInnerRadius[track] + 6, trackOuterRadius[track] - 6);
    //direction of the song's day
    float angle = dayAngle(dayNumber);
    //more plays = longer arc
    float length = map(Plays, 0, 12, 0, radians(360.0 / days.size()) * 0.85);

    //fade songs that aren't in the chosen time of day
    float alpha = 255;
    if (trackShown != -1 && track != trackShown) {
      alpha = 30;
    }

    //arc for the song
    noFill();
    stroke(groupColour(group), alpha);
    strokeWeight(5);
    strokeCap(ROUND);
    arc(center.x, center.y, r * 2, r * 2, angle - length / 2, angle + length / 2);
  }

  //to show key

  if (showKey) {
    Key();
  }

  //hint and bpm source
  noStroke();
  fill(150);
  textSize(11);
  textAlign(LEFT, BOTTOM);
  text("press K for key", 30, height - 20);
  textAlign(RIGHT, BOTTOM);
  text("BPM data: songbpm.com", width - 30, height - 20);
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

void keyPressed() {
  if (key == 'k' || key == 'K') {
    showKey = !showKey;
  }

  //1 2 3 show one time of day, 0 shows all
  if (key == '1') trackShown = 0;
  if (key == '2') trackShown = 1;
  if (key == '3') trackShown = 2;
  if (key == '0') trackShown = -1;
}
