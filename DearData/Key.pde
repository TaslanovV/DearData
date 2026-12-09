class Key {
  //key on the left side
  void display() {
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
    text("Keybindings: ",30,160);
    text("- 1,2,3 = morning/evening/night", 30, 190);
    text("- 0 = show all", 30, 210);
    text("- space = pause/unpause pulsing",30,225);

    fill(255);
    textSize(14);
    text("Genre:", 30, 245);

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
}
