class Vinyl {
  //setting center for all circles
  PVector center = new PVector();

  //where each track starts(inner) and ends(outer)
  float[] trackInnerRadius = {100, 180, 260};
  float[] trackOuterRadius = {165, 245, 330};
  String[] trackNames = {"MORNING", "EVENING", "NIGHT"};

  Vinyl(float x, float y) {
    center.x = x;
    center.y = y;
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
}
